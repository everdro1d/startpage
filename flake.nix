{ config, lib }:
{
  description = "Browser startpage flake";

  options.browserStartpage = {
    browserName = lib.mkOption {
      type = lib.types.str;
      description = "Name of the .config/ dir the browser uses.";
    };
  };

  outputs = { self }: {
    homeManagerModules.default = {
      home.file.".config/${config.browserStartpage.browserName}/startpage/" = {
        source = ./src;
        recursive = true;
      };
    };
  };
}

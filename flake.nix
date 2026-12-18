{
  description = "Browser startpage flake";

  outputs = { self }: {
    homeManagerModules.default = { config, lib, ... }: {
      options.browserStartpage = {
        browserName = lib.mkOption {
          type = lib.types.str;
          description = "Name of the .config/ dir the browser uses.";
        };
      };

      config = {
        home.file.".config/${config.browserStartpage.browserName}/startpage/" = {
          source = ./src;
          recursive = true;
        };
      };
    };
  };
}

From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question / Request: rofimoji as rofi mode
Date: Sun, 30 Mar 2025 17:01:49 +0000
Message-ID: <394618.c2764648446@nixpkgs.nixlore.dev>
In-Reply-To: <394618@nixpkgs.nixlore.dev>
References: <394618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394618#issuecomment-2764648446
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This setting is a homemanager one, you should ask over there: https://github.com/nix-community/home-manager/issues

Netherteless this is what their docs give as an example:
```nix
    package = mkOption {
      default = pkgs.rofi;
      type = types.package;
      description = ''
        Package providing the {command}`rofi` binary.
      '';
      example = literalExpression ''
        pkgs.rofi.override { plugins = [ pkgs.rofi-emoji ]; };
      '';
    };
```

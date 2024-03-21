From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mshr-h.veriloghdl: init at 1.13.2
Date: Thu, 21 Mar 2024 18:46:26 +0000
Message-ID: <270979.rc1534466351@nixpkgs.nixlore.dev>
In-Reply-To: <270979.patch.e89c47bbc5e5@nixpkgs.nixlore.dev>
References: <270979@nixpkgs.nixlore.dev> <270979.patch.e89c47bbc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270979#discussion_r1534466351
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2652,6 +2652,21 @@ let
> [...]
> +          sha256 = "sha256-axmXLwVmMCmf7Vov0MbSaqM921uKUDeggxhCNoc6eYA=";
> +        };
> +        meta = {
> +          license = lib.licenses.mit;
> +          description = "Verilog-HDL/SystemVerilog/Bluespec SystemVerilog support for VS Code.";
> +          homepage = "https://github.com/mshr-h/vscode-verilog-hdl-support";
> +          maintainers = [ lib.maintainers.newam ];
> +        };

```suggestion
        meta = {
          changelog = "https://marketplace.visualstudio.com/items/mshr-h.VerilogHDL/changelog";
          description = "A Visual Studio Code extension for supporting Verilog-HDL, SystemVerilog, Bluespec and SystemVerilog";
          downloadPage = "https://marketplace.visualstudio.com/items?itemName=mshr-h.VerilogHDL";
          homepage = "https://github.com/mshr-h/vscode-verilog-hdl-support";
          license = lib.licenses.mit;
          maintainers = [ lib.maintainers.newam ];
        };
```
* Please improve the description, I'm not knowledgeable in this field so I don't know the domain knowledge words to judge if that is right. Try to use the format I provided.
* changelog and downloadPage were missing
* Current version is 1.13.2

From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mshr-h.veriloghdl: init at 1.13.2
Date: Thu, 21 Mar 2024 19:57:10 +0000
Message-ID: <270979.rc1534584569@nixpkgs.nixlore.dev>
In-Reply-To: <270979.rc1534466351@nixpkgs.nixlore.dev>
References: <270979@nixpkgs.nixlore.dev> <270979.rc1534466351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270979#discussion_r1534584569
X-GitHub-Login: newAM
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

Your provided description is correct.

I fixed the other problems, thanks for the review!

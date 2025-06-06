From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Fri, 06 Jun 2025 15:14:02 +0000
Message-ID: <413785.c2949574432@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2949574432
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with this change would we be able to do something along the lines of
> 
> ```nix
> programs.vscode = {
>   enable = true;
>   package = pkgs.code-cursor;
>   extensions = with pkgs.vscode-extensions; [
>     ...
>   ];
> };
> ```

The vscode module is a home-manager module not a nixos one, and you can already do this.

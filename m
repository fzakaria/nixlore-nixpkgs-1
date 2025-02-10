From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeol: 0.10.3 -> 0.10.4
Date: Mon, 10 Feb 2025 09:30:53 +0000
Message-ID: <380846.rc1948708486@nixpkgs.nixlore.dev>
In-Reply-To: <380846.patch.083811ef4f1a@nixpkgs.nixlore.dev>
References: <380846@nixpkgs.nixlore.dev> <380846.patch.083811ef4f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380846#discussion_r1948708486
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeol/package.nix b/pkgs/by-name/xe/xeol/package.nix
> @@ -22,7 +22,6 @@ buildGoModule rec {
>    subPackages = [ "cmd/xeol/" ];
>  
>    ldflags = [
> -    "-w"

-s implies -w

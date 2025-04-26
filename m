From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: fix `--version` showing date in the 80s
Date: Sat, 26 Apr 2025 09:35:17 +0000
Message-ID: <401974.rc2061242082@nixpkgs.nixlore.dev>
In-Reply-To: <401974.rc2061241696@nixpkgs.nixlore.dev>
References: <401974@nixpkgs.nixlore.dev> <401974.rc2061241696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401974#discussion_r2061242082
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
> @@ -23,9 +23,18 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  ldflags = [

OK, I was hoping it would make it more readable. I'll make the change

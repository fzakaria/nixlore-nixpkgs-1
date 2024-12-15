From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zathura: 0.5.8 -> 0.5.11
Date: Sun, 15 Dec 2024 04:23:15 +0000
Message-ID: <365255.rc1885484429@nixpkgs.nixlore.dev>
In-Reply-To: <365255.patch.ad3fc738de5f@nixpkgs.nixlore.dev>
References: <365255@nixpkgs.nixlore.dev> <365255.patch.ad3fc738de5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365255#discussion_r1885484429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
> @@ -19,19 +19,16 @@
> [...]
> +  version = "0.4.5";
>  
>    outputs = [
>      "out"
>      "dev"
>    ];
>  
> -  src = fetchFromGitLab {

What's the problem with using a git checkout rather than upstream's tarball. I think we generally prefer the former due to incidents like xz.
You just have to switch to `fetchFromGitHub`: https://github.com/pwmt/girara

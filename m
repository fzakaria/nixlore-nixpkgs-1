From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.11
Date: Sun, 09 Feb 2025 12:30:27 +0000
Message-ID: <356843.rc1948080364@nixpkgs.nixlore.dev>
In-Reply-To: <356843.patch.bac0225525f2@nixpkgs.nixlore.dev>
References: <356843@nixpkgs.nixlore.dev> <356843.patch.bac0225525f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356843#discussion_r1948080364
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -33,7 +33,7 @@
>  
>  clangStdenv.mkDerivation (finalAttrs: {
>    pname = "aseprite";
> -  version = "1.3.7";
> +  version = "1.3.11";

A version change without a hash change is surely wrong - you'll need to adjust the hash in `src` accordingly.

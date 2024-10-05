From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-plugin-pijul.tests: fix the eval
Date: Sat, 05 Oct 2024 16:27:14 +0000
Message-ID: <346689.rc1788641913@nixpkgs.nixlore.dev>
In-Reply-To: <346689.rc1788639871@nixpkgs.nixlore.dev>
References: <346689@nixpkgs.nixlore.dev> <346689.rc1788639871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346689#discussion_r1788641913
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
> @@ -11,6 +11,7 @@
>    runCommand,
>    pijul,
>    nixVersions,
> +  nixVersion ? "nix_2_18",

Sounds good! Switched to `nixOverride`.

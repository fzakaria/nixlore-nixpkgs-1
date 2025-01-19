From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lix_2_92: init at 2.92.0
Date: Sun, 19 Jan 2025 12:32:33 +0000
Message-ID: <375030.rc1921543619@nixpkgs.nixlore.dev>
In-Reply-To: <375030.patch.f09aabfa6745@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev> <375030.patch.f09aabfa6745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030#discussion_r1921543619
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -4,14 +4,16 @@
> [...]
>    hash ? null,
> +  postFetch ? null,
>    src ? fetchFromGitHub {
>      owner = "lix-project";
>      repo = "lix";
>      rev = version;
> -    inherit hash;
> +    inherit hash postFetch;

will remove `postFetch`

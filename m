From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Tue, 20 Aug 2024 02:39:59 +0000
Message-ID: <334269.rc1722613906@nixpkgs.nixlore.dev>
In-Reply-To: <334269.rc1721380206@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.rc1721380206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1722613906
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -220,15 +226,27 @@ stdenv.mkDerivation {
>        done
>      '';
>  
> +  # This needs to run after _multioutDocs moves the docs to $doc
> +  postFixup = ''

oh yeah that's busted. i think i fixed it, testing it right now.

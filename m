From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: use patched editline
Date: Wed, 11 Sep 2024 03:38:29 +0000
Message-ID: <341131.rc1753076068@nixpkgs.nixlore.dev>
In-Reply-To: <341131.patch.10dff15f5a99@nixpkgs.nixlore.dev>
References: <341131@nixpkgs.nixlore.dev> <341131.patch.10dff15f5a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341131#discussion_r1753076068
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -30,6 +30,7 @@ assert (hash == null) -> (src != null);
>    cmake,
>    doxygen,
>    editline,
> +  fetchpatch,

Nit: This is no longer used.

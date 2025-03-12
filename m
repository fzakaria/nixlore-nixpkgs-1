From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: 2.10.1 -> 2.11.0
Date: Wed, 12 Mar 2025 09:06:00 +0000
Message-ID: <388758.rc1991001240@nixpkgs.nixlore.dev>
In-Reply-To: <388758.rc1990752241@nixpkgs.nixlore.dev>
References: <388758@nixpkgs.nixlore.dev> <388758.rc1990752241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388758#discussion_r1991001240
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  fetchpatch,

Forgot to remove it 😅

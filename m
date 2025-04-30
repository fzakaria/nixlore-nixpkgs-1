From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: Hardcode and remove top-level dependence
Date: Wed, 30 Apr 2025 07:19:20 +0000
Message-ID: <398602.rc2068037466@nixpkgs.nixlore.dev>
In-Reply-To: <398602.patch.6d8d6c0d475c@nixpkgs.nixlore.dev>
References: <398602@nixpkgs.nixlore.dev> <398602.patch.6d8d6c0d475c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398602#discussion_r2068037466
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
> @@ -8,7 +8,7 @@
>    yarn,
>    nodejs,
>    git,
> -  python3,
> +  python311,

Why this change?

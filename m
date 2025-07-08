From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hqplayerd: 5.5.0-13 -> 5.13.2-39
Date: Tue, 08 Jul 2025 18:54:07 +0000
Message-ID: <423315.rc2193231781@nixpkgs.nixlore.dev>
In-Reply-To: <423315.patch.29f345eadcee@nixpkgs.nixlore.dev>
References: <423315@nixpkgs.nixlore.dev> <423315.patch.29f345eadcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423315#discussion_r2193231781
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hq/hqplayerd/package.nix b/pkgs/by-name/hq/hqplayerd/package.nix
> @@ -7,36 +7,34 @@
>    cairo,
>    fetchurl,
>    flac,
> -  gcc12,
> +  gcc,

IMO it's better to always used a pinned gcc variant so bumps to gcc don't break this package.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: disable blas by default
Date: Mon, 12 May 2025 14:48:40 +0000
Message-ID: <406318.rc2084860131@nixpkgs.nixlore.dev>
In-Reply-To: <406318.rc2083966092@nixpkgs.nixlore.dev>
References: <406318@nixpkgs.nixlore.dev> <406318.rc2083966092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406318#discussion_r2084860131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
> @@ -24,7 +24,7 @@
>    xxHash,
>    zstd,
>    libarchive,
> -  withBlas ? true,
> +  withBlas ? false,

Done.

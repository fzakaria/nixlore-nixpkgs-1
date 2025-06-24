From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Tue, 24 Jun 2025 02:09:00 +0000
Message-ID: <380842.rc2162825161@nixpkgs.nixlore.dev>
In-Reply-To: <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev> <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#discussion_r2162825161
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -27,6 +27,8 @@
>    tzdata,
>    which,
>    zlib,
> +  # Configuration

How about adding the upstream issue URL here? https://github.com/crystal-lang/crystal/issues/12299

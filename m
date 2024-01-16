From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 16:17:33 +0000
Message-ID: <278750.rc1453660101@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1453615875@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1453615875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1453660101
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  preConfigure = ''
> +    ./bootstrap
> +  '';
> +
> +  configureFlags = [
> +    "--with-pic"
> +    "CXXFLAGS=-std=c++14"

Oops.. Sorry for this, didn't have much time and forgot to edit.

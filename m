From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.4.1 -> 2.5.0
Date: Wed, 20 Aug 2025 16:36:50 +0000
Message-ID: <421920.rc2288723478@nixpkgs.nixlore.dev>
In-Reply-To: <421920.rc2288568560@nixpkgs.nixlore.dev>
References: <421920@nixpkgs.nixlore.dev> <421920.rc2288568560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421920#discussion_r2288723478
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -8,6 +8,7 @@
>    fuse3,
>    lzip,
>    patch,
> +  protobuf_27,

Yeah if I add https://github.com/apache/buildstream/commit/9c4378ab2ec71b6b79ef90ee4bd950dd709a0310 and https://github.com/apache/buildstream/commit/456a464b2581c52cad2b0b48596f5c19ad1db23f as patches and drop the `protobuf_27` override 2.5.0 builds fine, so probably worth waiting for a new release

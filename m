From: "Banh-Canh" <Banh-Canh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netfetch: init at 5.2.10
Date: Mon, 02 Sep 2024 15:28:23 +0000
Message-ID: <338698.rc1741068819@nixpkgs.nixlore.dev>
In-Reply-To: <338698.rc1741026407@nixpkgs.nixlore.dev>
References: <338698@nixpkgs.nixlore.dev> <338698.rc1741026407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338698#discussion_r1741068819
X-GitHub-Login: Banh-Canh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netfetch/package.nix b/pkgs/by-name/ne/netfetch/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  stdenv,
> +}:
> +let
> +  version = "5.2.10";
> +in
> +buildGoModule {
> +  pname = "netfetch";
> +  version = "5.2.10";

Opted for rec version, i like it, less verbosity but i'm open to anything

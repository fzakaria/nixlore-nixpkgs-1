From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptunnel: init at 0.72
Date: Sun, 18 Feb 2024 09:38:26 +0000
Message-ID: <289636.rc1493710695@nixpkgs.nixlore.dev>
In-Reply-To: <289636.patch.2dd5557a26c1@nixpkgs.nixlore.dev>
References: <289636@nixpkgs.nixlore.dev> <289636.patch.2dd5557a26c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289636#discussion_r1493710695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptunnel/package.nix b/pkgs/by-name/pt/ptunnel/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, fetchpatch

```suggestion
, fetchpatch
```
trailing white space breaking editorconfig test

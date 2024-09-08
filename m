From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 13:35:37 +0000
Message-ID: <276662.rc1749235876@nixpkgs.nixlore.dev>
In-Reply-To: <276662.patch.387bdb9c5e5b@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.patch.387bdb9c5e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749235876
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
> @@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libxslt
>      pkg-config
>      python3

```suggestion
    python3Packages.python
```

From: "RoyDubnium" <RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdiskinfo: init at 0.2
Date: Tue, 13 Aug 2024 15:50:44 +0000
Message-ID: <334388.rc1715539988@nixpkgs.nixlore.dev>
In-Reply-To: <334388.rc1715424724@nixpkgs.nixlore.dev>
References: <334388@nixpkgs.nixlore.dev> <334388.rc1715424724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334388#discussion_r1715539988
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    qt6.full

It would appear so. The derivation builds with just qtbase.

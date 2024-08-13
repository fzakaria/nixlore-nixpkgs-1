From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdiskinfo: init at 0.2
Date: Tue, 13 Aug 2024 14:43:05 +0000
Message-ID: <334388.rc1715424724@nixpkgs.nixlore.dev>
In-Reply-To: <334388.patch.745c7c016504@nixpkgs.nixlore.dev>
References: <334388@nixpkgs.nixlore.dev> <334388.patch.745c7c016504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334388#discussion_r1715424724
X-GitHub-Login: AndersonTorres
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

is this needed? Isn't there a small set of subpackages?

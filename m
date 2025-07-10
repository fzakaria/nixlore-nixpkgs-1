From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: 0-unstable-2024-11-08 -> 0-unstable-2025-05-17
Date: Thu, 10 Jul 2025 14:13:45 +0000
Message-ID: <422800.rc2197862759@nixpkgs.nixlore.dev>
In-Reply-To: <422800.patch.0e1c45ba203e@nixpkgs.nixlore.dev>
References: <422800@nixpkgs.nixlore.dev> <422800.patch.0e1c45ba203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422800#discussion_r2197862759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
> @@ -2,102 +2,119 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Almamu";
>      repo = "linux-wallpaperengine";
> -    rev = "4a063d0b84d331a0086b3f4605358ee177328d41";
> -    hash = "sha256-IRTGFxHPRRRSg0J07pq8fpo1XbMT4aZC+wMVimZlH/Y=";
> +    rev = "be0fc25e72203310f268221a132c5d765874b02c";
> +    hash = "sha256-Wkxt6c5aSMJnQPx/n8MeNKLQ8YmdFilzhJ1wQooKprI=";
> +    fetchSubmodules = true;

nit: submodules influence the hash, hence it should be written above hash but a nit

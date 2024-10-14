From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mjmap: init at 0.1.0-unstable-2023-11-13
Date: Mon, 14 Oct 2024 01:33:19 +0000
Message-ID: <346977.rc1798660856@nixpkgs.nixlore.dev>
In-Reply-To: <346977.rc1798660291@nixpkgs.nixlore.dev>
References: <346977@nixpkgs.nixlore.dev> <346977.rc1798660291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346977#discussion_r1798660856
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mj/mjmap/package.nix b/pkgs/by-name/mj/mjmap/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/mjmap --version >/dev/null
> +
> +    runHook postInstallCheck
> +  '';

Nope, because it reports its version as `0.0.0` 🫠

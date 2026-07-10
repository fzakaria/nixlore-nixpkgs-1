From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Fri, 10 Jul 2026 15:21:13 +0000
Message-ID: <521762.rc3560029334@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc3397732459@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc3397732459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3560029334
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260710152113.bVNl6a1cveKJQTnjXjPQr0mjw71axKEYk50mSEMgLzc@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,285 @@
> [...]
> +        writableTmpDirAsHomeHook
> +      ]
> +      ++ lib.optionals stdenv.hostPlatform.isLinux [
> +        autoPatchelfHook
> +      ];
> +
> +      buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
> +        map lib.getLib [

No need to apologize. I think I'll do that. Anything else about the diff you would recommend fixing?

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Wed, 04 Jun 2025 22:06:45 +0000
Message-ID: <410379.rc2127522158@nixpkgs.nixlore.dev>
In-Reply-To: <410379.patch.ff8ec41663b6@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev> <410379.patch.ff8ec41663b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#discussion_r2127522158
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rucio/package.nix b/pkgs/by-name/ru/rucio/package.nix
> @@ -0,0 +1,7 @@
> +{ python312Packages }:
> +
> +# Pinned to python 3.12 while python313Packages.future does not evaluate and
> +# until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved

Let's move this to `pkgs/top-level/all-packages.nix` as mentioned above.

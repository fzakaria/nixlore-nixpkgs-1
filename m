From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsure: init at 0.4.0-unstable-2025-04-15
Date: Thu, 17 Apr 2025 19:17:39 +0000
Message-ID: <399529.rc2049515267@nixpkgs.nixlore.dev>
In-Reply-To: <399529.patch.951c787a496f@nixpkgs.nixlore.dev>
References: <399529@nixpkgs.nixlore.dev> <399529.patch.951c787a496f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399529#discussion_r2049515267
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = "unsure";
> +    rev = "4f36e11175d172c1969a0256b7204bb1377f6ead";
> +    sha256 = "sha256-tXzJNxKG/ROMC1KPSxVpQe28G9AFg8JOgyKuxwLULMA=";
> +  };
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  passthru = {

How's this?

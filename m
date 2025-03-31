From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptographic-id-rs: init at 0.4.1
Date: Mon, 31 Mar 2025 13:21:55 +0000
Message-ID: <394849.rc2021038313@nixpkgs.nixlore.dev>
In-Reply-To: <394849.rc2020952527@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev> <394849.rc2020952527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849#discussion_r2021038313
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptographic-id-rs/package.nix b/pkgs/by-name/cr/cryptographic-id-rs/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-xlP6u+c8R6c1aevod1CwBN+8Y2M/f2jvKzWUHrgqmVM=";
> +
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook

You can leave it then.

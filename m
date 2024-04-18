From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-serve: init at 0.2.0
Date: Thu, 18 Apr 2024 15:35:13 +0000
Message-ID: <304618.rc1570986479@nixpkgs.nixlore.dev>
In-Reply-To: <304618.rc1570483720@nixpkgs.nixlore.dev>
References: <304618@nixpkgs.nixlore.dev> <304618.rc1570483720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304618#discussion_r1570986479
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-serve/package.nix b/pkgs/by-name/qu/quick-serve/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  cargoHash = "sha256-Cogt3eS97CM0Ym0k1C74NfIzNeC3ajIWdTsvwZtRL0U=";
> +
> +  patches = [./remove-e2e-test-path.patch];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoPatchelfHook

It's probably not, just some dlopen code

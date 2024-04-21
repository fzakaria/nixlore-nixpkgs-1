From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-serve: init at 0.2.0
Date: Sun, 21 Apr 2024 20:17:14 +0000
Message-ID: <304618.rc1573904838@nixpkgs.nixlore.dev>
In-Reply-To: <304618.rc1570482515@nixpkgs.nixlore.dev>
References: <304618@nixpkgs.nixlore.dev> <304618.rc1570482515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304618#discussion_r1573904838
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-serve/package.nix b/pkgs/by-name/qu/quick-serve/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  cargoHash = "sha256-Cogt3eS97CM0Ym0k1C74NfIzNeC3ajIWdTsvwZtRL0U=";
> +
> +  patches = [./remove-e2e-test-path.patch];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoPatchelfHook
> +    wget

ah sorry missed that somehow. will have to go back through some of the readmes. fixed now

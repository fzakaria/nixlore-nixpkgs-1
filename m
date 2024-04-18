From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-serve: init at 0.2.0
Date: Thu, 18 Apr 2024 10:54:29 +0000
Message-ID: <304618.rc1570483720@nixpkgs.nixlore.dev>
In-Reply-To: <304618.patch.9abf7af52a35@nixpkgs.nixlore.dev>
References: <304618@nixpkgs.nixlore.dev> <304618.patch.9abf7af52a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304618#discussion_r1570483720
X-GitHub-Login: SuperSandro2000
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

Please set [source provenance](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#source-provenance-sec-meta-sourceprovenance) when using recompiled binaries.

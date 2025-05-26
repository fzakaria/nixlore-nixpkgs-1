From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: handleTest -> runTest, batch 1
Date: Mon, 26 May 2025 11:39:09 +0000
Message-ID: <410569.rc2107145042@nixpkgs.nixlore.dev>
In-Reply-To: <410569.patch.f34483be5ee2@nixpkgs.nixlore.dev>
References: <410569@nixpkgs.nixlore.dev> <410569.patch.f34483be5ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410569#discussion_r2107145042
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -627,72 +627,72 @@ in
> [...]
> -  inspircd = handleTest ./inspircd.nix { };
>    installer = handleTest ./installer.nix { };
>    installer-systemd-stage-1 = handleTest ./installer-systemd-stage-1.nix { };
> -  intune = handleTest ./intune.nix { };
> +  initrd-luks-empty-passphrase = runTest ./initrd-luks-empty-passphrase.nix;
> +  initrdNetwork = runTest ./initrd-network.nix;
> +  input-remapper = runTest ./input-remapper.nix;
> +  inspircd = runTest ./inspircd.nix;

Unalphabetical

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 30 Aug 2026 01:49:23 +0000
Message-ID: <533760.rc3888199535@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.6268dd25adca@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.6268dd25adca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3888199535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260830014923.oSUNZYuvdxK0iEfc0eV2McydCLePeuw7dsrPLZF15Rs@z>

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1341,6 +1341,7 @@ in
>    overlayfs = runTest ./overlayfs.nix;
>    owi = runTest ./owi.nix;
>    owncast = runTest ./owncast.nix;
> +  oxibooru = handleTest ./oxibooru.nix { };

Please use runTest

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authentik: init
Date: Thu, 13 Feb 2025 07:35:16 +0000
Message-ID: <375509.rc1953964114@nixpkgs.nixlore.dev>
In-Reply-To: <375509.patch.eeaf6f21b488@nixpkgs.nixlore.dev>
References: <375509@nixpkgs.nixlore.dev> <375509.patch.eeaf6f21b488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375509#discussion_r1953964114
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -143,6 +143,7 @@ in {
>    audiobookshelf = handleTest ./audiobookshelf.nix {};
>    auth-mysql = handleTest ./auth-mysql.nix {};
>    authelia = handleTest ./authelia.nix {};
> +  authentik = handleTest ./authentik.nix {};

Please use runTest here

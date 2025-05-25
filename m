From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 3.2.0 -> 3.4.0
Date: Sun, 25 May 2025 08:15:28 +0000
Message-ID: <410596.rc2106123103@nixpkgs.nixlore.dev>
In-Reply-To: <410596.patch.b8c8b5c847fb@nixpkgs.nixlore.dev>
References: <410596@nixpkgs.nixlore.dev> <410596.patch.b8c8b5c847fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410596#discussion_r2106123103
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendht/package.nix b/pkgs/by-name/op/opendht/package.nix
> @@ -61,20 +62,17 @@ stdenv.mkDerivation {
>        "-DOPENDHT_PUSH_NOTIFICATIONS=ON"
>      ];
>  
> -  # https://github.com/savoirfairelinux/opendht/issues/612
> -  postPatch = ''

For reference, this was fixed upstream with the same replacement https://github.com/savoirfairelinux/opendht/commit/546a960951e135ff5cd26fd7249034534c982ace

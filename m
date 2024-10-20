From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-sliding-sync: drop
Date: Sun, 20 Oct 2024 21:10:01 +0000
Message-ID: <350095.rc1807943650@nixpkgs.nixlore.dev>
In-Reply-To: <350095.patch.6306bf790e8e@nixpkgs.nixlore.dev>
References: <350095@nixpkgs.nixlore.dev> <350095.patch.6306bf790e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350095#discussion_r1807943650
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1026,6 +1026,7 @@ mapAliases {
>    matrique = throw "'matrique' has been renamed to/replaced by 'spectral'"; # Converted to throw 2024-10-17
>    matrixcli = throw "'matrixcli' has been removed due to being unmaintained and broken functionality. Recommend 'matrix-commander' as an alternative"; # Added 2024-03-09
>    matrix-recorder = throw "matrix-recorder has been removed due to being unmaintained"; # Added 2023-05-21
> +  matrix-sliding-sync = throw "matrix-sliding-sync has been removed as matrix-synapse 114.0 and later covers its functionality"; # Added 2024-10-20

Can you also add a release note entry for this?

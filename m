From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 22:05:08 +0000
Message-ID: <342138.rc1912546688@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.3c04dffb094b@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.3c04dffb094b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912546688
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
> @@ -0,0 +1,120 @@
> [...]
> +    idA = genNodeId "a";
> +    idB = genNodeId "b";
> +    idC = genNodeId "c";
> +    testPasswordFile = pkgs.writeText "syncthing-test-password" "it's a secret";
> +  in
> +  {
> +    name = "syncthing";
> +    meta.maintainers = with pkgs.lib.maintainers; [ zarelit ];

I don't know what the proper etiquette is here for adding other people to new tests. @zarelit, is this OK?

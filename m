From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Wed, 19 Feb 2025 17:55:26 +0000
Message-ID: <383442.rc1962134593@nixpkgs.nixlore.dev>
In-Reply-To: <383442.patch.1b7b89c4efc7@nixpkgs.nixlore.dev>
References: <383442@nixpkgs.nixlore.dev> <383442.patch.1b7b89c4efc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383442#discussion_r1962134593
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1025,6 +1025,7 @@ in {
>    syncthing-no-settings = handleTest ./syncthing-no-settings.nix {};
>    syncthing-init = handleTest ./syncthing-init.nix {};
>    syncthing-many-devices = handleTest ./syncthing-many-devices.nix {};
> +  syncthing-folders = handleTest ./syncthing-folders.nix {};

Should be `runTest`.

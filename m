From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sat, 08 Mar 2025 01:43:55 +0000
Message-ID: <385145.rc1985923631@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1985923631
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -829,6 +829,7 @@ in {
>    opensnitch = handleTest ./opensnitch.nix {};
>    openssh = handleTest ./openssh.nix {};
>    octoprint = handleTest ./octoprint.nix {};
> +  opencloud = handleTest ./opencloud.nix {};

`runTest` seems preferred over `handleTest` per #386873.

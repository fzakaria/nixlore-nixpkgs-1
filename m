From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Thu, 06 Mar 2025 11:52:17 +0000
Message-ID: <378966.rc1983217999@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1982385104@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1982385104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1983217999
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -592,6 +592,7 @@ in {
>    mate-wayland = handleTest ./mate-wayland.nix {};
>    matter-server = handleTest ./matter-server.nix {};
>    matomo = runTest ./matomo.nix;
> +  matrix-alertmanager = handleTest ./matrix/matrix-alertmanager.nix {};

Changed to use `runTest`.

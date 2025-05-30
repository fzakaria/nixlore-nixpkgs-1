From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 30 May 2025 07:12:41 +0000
Message-ID: <329496.rc2115283095@nixpkgs.nixlore.dev>
In-Reply-To: <329496.rc2115262230@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.rc2115262230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2115283095
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lemurs-wayland-script.nix b/nixos/tests/lemurs-wayland-script.nix
> @@ -0,0 +1,52 @@
> +import ./make-test-python.nix (

Seconded. I forget we are transitioning to runtest.

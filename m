From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.18 -> 2.0.20
Date: Fri, 18 Oct 2024 13:32:00 +0000
Message-ID: <349233.rc1806499158@nixpkgs.nixlore.dev>
In-Reply-To: <349233.patch.bff96234a226@nixpkgs.nixlore.dev>
References: <349233@nixpkgs.nixlore.dev> <349233.patch.bff96234a226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349233#discussion_r1806499158
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -30,24 +30,15 @@ let
> [...]
> -    (fetchpatch {
> -      name = "revert-cmake-shared-to-module.patch"; # See https://github.com/eclipse/mosquitto/issues/2277
> -      url = "https://github.com/eclipse/mosquitto/commit/e21eaeca37196439b3e89bb8fd2eb1903ef94845.patch";
> -      sha256 = "14syi2c1rks8sl2aw09my276w45yq1iasvzkqcrqwy4drdqrf069";
> -      revert = true;
> -    })
> -  ];
> -

@LeSuisse you added the `patch` section in commit ded0f0ede6c5ebda4eb88e8158a4115b2780a9fe, do you have any inputs on removing it?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/paperless:_Update_PrivateNetwork_in_case_?= =?utf-8?q?of_using_SQLite_for_pa=E2=80=A6?=
Date: Thu, 11 Dec 2025 01:50:58 +0000
Message-ID: <388414.rc2608838020@nixpkgs.nixlore.dev>
In-Reply-To: <388414.patch.f587cc06edba@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev> <388414.patch.f587cc06edba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414#discussion_r2608838020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -327,7 +328,7 @@ in
>          inherit (cfg) user;
>          inherit (config.users.users.${cfg.user}) group;
>        };
> -    in {
> +    in

We cannot remove the { here

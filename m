From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Wed, 09 Jul 2025 18:25:37 +0000
Message-ID: <423835.rc2195711005@nixpkgs.nixlore.dev>
In-Reply-To: <423835.patch.96ded83be658@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.patch.96ded83be658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2195711005
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clickhouse/base.nix b/nixos/tests/clickhouse/base.nix
> @@ -1,10 +1,13 @@
> -{ pkgs, ... }:
> +{ pkgs, package, ... }:
>  {
>    name = "clickhouse";
>    meta.maintainers = with pkgs.lib.maintainers; [ jpds ];

Could you add me as a maintainer too please.

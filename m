From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Tue, 04 Mar 2025 09:56:33 +0000
Message-ID: <370003.rc1979057559@nixpkgs.nixlore.dev>
In-Reply-To: <370003.rc1977916185@nixpkgs.nixlore.dev>
References: <370003@nixpkgs.nixlore.dev> <370003.rc1977916185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370003#discussion_r1979057559
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -63,16 +63,16 @@ in
>            freeformType = attrsOf str;
>            options = {
>              database_path = lib.mkOption {
> -              default = "/var/lib/osquery/osquery.db";
> +              default = "osquery/osquery.db";

@LeSuisse I've updated the module with the changes. Does it match what you were asking?

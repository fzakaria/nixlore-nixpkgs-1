From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Wed, 09 Oct 2024 14:19:16 +0000
Message-ID: <298757.rc1793619024@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.a521fec1bf29@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.a521fec1bf29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1793619024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -231,6 +231,17 @@ mapAliases {
>    ccloud-cli = throw "ccloud-cli has been removed, please use confluent-cli instead"; # Added 2023-06-09
>    certmgr-selfsigned = certmgr; # Added 2023-11-30
>    challenger = taler-challenger; # Added 2024-09-04
> +  check_smartmon = throw "'check_smartmon' has been renamed to 'nagiosPlugins.check_smartmon'"; # Added 2024-05-03

Those should reference the new packages instead of using throws

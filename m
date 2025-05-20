From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Tue, 20 May 2025 18:32:07 +0000
Message-ID: <407768.rc2098627272@nixpkgs.nixlore.dev>
In-Reply-To: <407768.rc2095920919@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev> <407768.rc2095920919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#discussion_r2098627272
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -282,9 +282,19 @@ in
> [...]
>            };
>            db_path = mkOption {
> -            description = "Path to Kanidm database.";
> +            description = ''
> +              Path to Kanidm database.
> +
> +              ::: {.warning
> +              Please note that while it is now possible to modify this option, extra care

Done, I'll push it as part of the other comment when that gets figured out

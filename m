From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Thu, 27 Feb 2025 20:51:28 +0000
Message-ID: <385637.rc1974320492@nixpkgs.nixlore.dev>
In-Reply-To: <385637.patch.4de77741a55e@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev> <385637.patch.4de77741a55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#discussion_r1974320492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -288,6 +301,29 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable (lib.mkMerge [ {
> +    environment.systemPackages = [ manage ];

That came from #367496 . Going to remove that or rebase the PR.

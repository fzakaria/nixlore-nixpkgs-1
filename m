From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/automx2: multi-domain support, service improvements, configurability
Date: Tue, 21 Jan 2025 14:39:23 +0000
Message-ID: <370074.rc1923849865@nixpkgs.nixlore.dev>
In-Reply-To: <370074.patch.89aa3123ed96@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev> <370074.patch.89aa3123ed96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074#discussion_r1923849865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
> @@ -105,4 +111,10 @@ in
>        };
>      };
>    };
> +
> +  imports = [

minor: Normally we place imports between options and config

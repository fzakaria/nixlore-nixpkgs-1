From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager-receiver: 2025.5.21 -> 2025.7.2
Date: Wed, 02 Jul 2025 19:35:07 +0000
Message-ID: <421872.rc2180834349@nixpkgs.nixlore.dev>
In-Reply-To: <421872.rc2180751899@nixpkgs.nixlore.dev>
References: <421872@nixpkgs.nixlore.dev> <421872.rc2180751899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421872#discussion_r2180834349
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
> @@ -2,27 +2,35 @@
> [...]
>    buildGo124Module,
>    fetchFromGitHub,
> +  versionCheckHook,
>    nix-update-script,
>  }:
>  
> -buildGo124Module rec {
> +buildGo124Module (finalAttrs: {

> With all due respect, this sentence is grammatically incorrect and I plainly do not understand it. Could you rephrase your argument please?

Hi,

Sorry, my sentence was incorrect.
Basically, the application is validated in Ammout 1.24. I simply wanted to avoid changing that.
Because I don't think it's necessary to change it.
But if that is not possible then I would change.

Best Regards.

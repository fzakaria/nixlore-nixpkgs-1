From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Wed, 13 Nov 2024 19:51:37 +0000
Message-ID: <310484.rc1841075566@nixpkgs.nixlore.dev>
In-Reply-To: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1841075566
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -69,6 +69,10 @@ let
>      {option}`users.mutableUsers` is false, you cannot change
>      user passwords, they will always be set according to the password
>      options.
> +
> +    NOTE: one exception is if `systemd.sysusers.enable = true;`. In this case

I think you can cross-reference this option with `[](#opt-systemd.sysusers.enable)`.

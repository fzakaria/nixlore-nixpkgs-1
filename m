From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 28 Nov 2023 22:50:49 +0000
Message-ID: <270727.rc1408511530@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.d4a8fe24c235@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.d4a8fe24c235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408511530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
> @@ -89,3 +89,16 @@ A user can be deleted using `userdel`:
>  The flag `-r` deletes the user's home directory. Accounts can be
>  modified using `usermod`. Unix groups can be managed using `groupadd`,
>  `groupmod` and `groupdel`.
> +
> +## Create users and groups with `systemd-sysusers` {#sec-systemd-sysusers}
> +
> +Note: This is experimental.

Don't we have fancy yellow highlight boxes for such things?

I think they are made like

:::NOTE
some text
:::

From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus.ui: upgrade zabbly patches, split from lxd
Date: Mon, 11 Mar 2024 12:15:35 +0000
Message-ID: <294802.rc1519620739@nixpkgs.nixlore.dev>
In-Reply-To: <294802.rc1518969935@nixpkgs.nixlore.dev>
References: <294802@nixpkgs.nixlore.dev> <294802.rc1518969935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294802#discussion_r1519620739
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/ui.nix b/pkgs/by-name/in/incus/ui.nix
> @@ -1,32 +1,87 @@
> [...]
>    '';
> -})
> +
> +  passthru.tests.default = nixosTests.incus.ui;
> +
> +  meta = {
> +    description = "Web user interface for Incus";
> +    homepage = "https://github.com/canonical/lxd-ui";

I don't think the license has changed by modification, so we should probably leave it.

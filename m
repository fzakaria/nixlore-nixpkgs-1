From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quickgui: 1.2.8 -> 1.2.10
Date: Mon, 12 Aug 2024 11:55:44 +0000
Message-ID: <323381.rc1713619974@nixpkgs.nixlore.dev>
In-Reply-To: <323381.patch.671664343de6@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev> <323381.patch.671664343de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381#discussion_r1713619974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
> @@ -1,67 +1,58 @@
> [...]
> +  ];
> +
>    meta = with lib; {
> -    description = "Flutter frontend for quickemu";
> +    description = "An elegant virtual machine manager for the desktop";
>      homepage = "https://github.com/quickemu-project/quickgui";
> -    changelog = "https://github.com/quickemu-project/quickgui/releases/tag/v${version}";
> +    changelog = "https://github.com/quickemu-project/quickgui/releases/";

The old changelog URL was more correct and the information will be filled in by various tools

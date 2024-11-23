From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.21 -> 0.0.23
Date: Sat, 23 Nov 2024 05:54:38 +0000
Message-ID: <358324.rc1855110076@nixpkgs.nixlore.dev>
In-Reply-To: <358324.rc1855091405@nixpkgs.nixlore.dev>
References: <358324@nixpkgs.nixlore.dev> <358324.rc1855091405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358324#discussion_r1855110076
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmfakecloud/webui.nix b/pkgs/by-name/rm/rmfakecloud/webui.nix
> @@ -1,37 +1,46 @@
> [...]
> +    nodejs
> +    pnpm_9.configHook
> +  ];
> +
>    meta = with lib; {
>      description = "Only the webui files for rmfakecloud";
>      homepage = "https://ddvk.github.io/rmfakecloud/";
>      license = licenses.agpl3Only;

No, you should rather inherit the meta attributes that the two share from rmfakecloud.

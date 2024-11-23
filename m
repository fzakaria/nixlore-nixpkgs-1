From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.21 -> 0.0.23
Date: Sat, 23 Nov 2024 05:50:06 +0000
Message-ID: <358324.rc1855102022@nixpkgs.nixlore.dev>
In-Reply-To: <358324.rc1855091405@nixpkgs.nixlore.dev>
References: <358324@nixpkgs.nixlore.dev> <358324.rc1855091405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358324#discussion_r1855102022
X-GitHub-Login: martinetd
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

That derivation cannot be eused as is so I'd ather remove all the meta fluff instead (it's a build dep of rmfakecloud itself which has maintainers)

Is that ok?

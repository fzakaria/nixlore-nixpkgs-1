From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sun, 06 Oct 2024 12:20:50 +0000
Message-ID: <339874.rc1789061264@nixpkgs.nixlore.dev>
In-Reply-To: <339874.rc1788655836@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.rc1788655836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1789061264
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +40,36 @@ in {
> [...]
> +            -r "''${REPLAYDURATION:-30}" \
> +            -o "''${OUTPUTDIR:-%h/Videos}" \
> +            -df "''${MAKEFOLDERS:-no}" \
> +            $ADDITIONAL_ARGS \
> +            -cr "''${COLOR_RANGE:-limited}" \
> +            -keyint "''${KEYINT:-2}" \
> +            -restore-portal-session "''${RESTORE_PORTAL_SESSION:-yes}" \
> +            -encoder "''${ENCODER:-gpu}"

I will work on this in another PR

https://github.com/NixOS/nixpkgs/pull/339874#issuecomment-2395418949

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blendfarm: update to net8, apply upstream fixes
Date: Fri, 29 Nov 2024 10:01:49 +0000
Message-ID: <359357.rc1863270245@nixpkgs.nixlore.dev>
In-Reply-To: <359357.patch.95f9644af62d@nixpkgs.nixlore.dev>
References: <359357@nixpkgs.nixlore.dev> <359357.patch.95f9644af62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359357#discussion_r1863270245
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blendfarm/package.nix b/pkgs/by-name/bl/blendfarm/package.nix
> @@ -54,6 +55,19 @@ buildDotnetModule rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/LogicReinc/LogicReinc.BlendFarm/commit/aecfb0a69f9e418158d4a09ec955e0c3f4d8f062.patch?full_index=1";
> +      hash = "sha256-GaIED/TuEa2BYNNfy+/auvLzj7J7HUo2QvUq+pYJPMc=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/LogicReinc/LogicReinc.BlendFarm/commit/6276136de0fc567d3a2cc2ecff6effc27688d1a4.patch?full_index=1";
> +      hash = "sha256-F4XW79fAMmdmDpUC0Ktt1YRpzUuMcRQp+48ryZFkSi4=";
> +    })

Please include the patch instead, as noted in https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches. Please also write in comment what they do and tracking link.

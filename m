From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Tue, 18 Mar 2025 08:06:11 +0000
Message-ID: <389441.rc2000427992@nixpkgs.nixlore.dev>
In-Reply-To: <389441.rc1997656086@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.rc1997656086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r2000427992
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libpulseaudio
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    pulsectl
> +    pygobject3
> +  ];
> +

There is a section in the contributing.md: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests

Not much beyond that, however.

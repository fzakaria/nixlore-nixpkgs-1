From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Thu, 06 Feb 2025 19:24:45 +0000
Message-ID: <371569.rc1945299165@nixpkgs.nixlore.dev>
In-Reply-To: <371569.patch.56a034bda41b@nixpkgs.nixlore.dev>
References: <371569@nixpkgs.nixlore.dev> <371569.patch.56a034bda41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371569#discussion_r1945299165
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23308,6 +23308,11 @@
>      githubId = 9870613;
>      name = "Hubert Mühlhans";
>    };
> +  tris203 = {
> +    email = "admin@snappeh.com";

This is missing the `name` attribute: https://hydra.nixos.org/jobset/nixos/unstable-small#tabs-errors

From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.10.7 -> 0.11.5; stalwart-mail.webadmin: 0.1.20 -> 0.1.24
Date: Wed, 29 Jan 2025 10:07:22 +0000
Message-ID: <377252.rc1933593216@nixpkgs.nixlore.dev>
In-Reply-To: <377252.rc1932462242@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev> <377252.rc1932462242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252#discussion_r1933593216
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
> @@ -3,25 +3,33 @@
> [...]
> +    "stalwart-cli"
> +  ];
> +  cargoTestFlags = [
> +    "--package"
> +    "stalwart-cli"
> +  ];
> +
> +  postPatch = ''

We can skip that version, is just a fix to the included Dockerfile. https://github.com/stalwartlabs/mail-server/compare/v0.11.2...v0.11.3

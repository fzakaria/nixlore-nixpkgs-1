From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: refactor, wrap with runtime inputs, enable checks, add maintainer
Date: Fri, 24 Nov 2023 20:11:07 +0000
Message-ID: <268840.rc1404626436@nixpkgs.nixlore.dev>
In-Reply-To: <268840.rc1403150579@nixpkgs.nixlore.dev>
References: <268840@nixpkgs.nixlore.dev> <268840.rc1403150579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268840#discussion_r1404626436
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  pythonRemoveDeps = [
> +    "PySide6-Essentials"
> +  ];
> +
> +  nativeBuildInputs = [
> +    ps.pythonRelaxDepsHook
> +    ps.poetry-core
> +  ];

I'll resolve the related suggestions, keeping this one open

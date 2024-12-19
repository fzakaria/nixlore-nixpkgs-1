From: "Orbsa" <Orbsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noita-entangled-worlds: init at 0.32.5
Date: Thu, 19 Dec 2024 00:27:45 +0000
Message-ID: <365769.rc1890986351@nixpkgs.nixlore.dev>
In-Reply-To: <365769.rc1889546152@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev> <365769.rc1889546152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769#discussion_r1890986351
X-GitHub-Login: Orbsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pkgs.makeWrapper
> +    pkgs.steam-run
> +  ];
> +
> +  unpackPhase = ''
> +    mkdir source
> +    unzip $src -d source
> +  '';

Removing the unpackPhase and/or the associated unzip pkg fails to unzip during the unpack phase.

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kup: init at 0.10.0
Date: Thu, 11 Jul 2024 08:15:35 +0000
Message-ID: <326205.rc1673601070@nixpkgs.nixlore.dev>
In-Reply-To: <326205.patch.035f0e6936ac@nixpkgs.nixlore.dev>
References: <326205@nixpkgs.nixlore.dev> <326205.patch.035f0e6936ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326205#discussion_r1673601070
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kup/default.nix b/pkgs/kde/misc/kup/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    domain = "invent.kde.org";
> +    owner = "system";
> +    repo = "kup";
> +    rev = "130face33a7500b6f881cf8dc7114a2ba2ea1081";
> +    hash = "sha256-G/GXmcQI1OBnCE7saPHeHDAMeL2WR6nVttMlKV2e01I=";
> +  };
> +
> +  buildInputs = [ libgit2 ];

Probably want `extraBuildInputs` here, so it pulls the rest from the metadata

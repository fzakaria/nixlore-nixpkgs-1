From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Tue, 18 Jun 2024 03:32:06 +0000
Message-ID: <288931.rc1643701040@nixpkgs.nixlore.dev>
In-Reply-To: <288931.patch.35a5615fa262@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.patch.35a5615fa262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1643701040
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "https://github.com/chipsenkbeil/choose/releases/download/${version}/choose";
> +    hash = "sha256-HQ77LiosHWo5gwcmq3Qz2mTMIsou7Rnv1meAkMu54yU=";
> +  };
> +
> +  dontBuild = true;
> +  dontUnpack = true;
> +
> +  installPhase = ''

install hooks are missing

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotcrp: init at 3.0b3
Date: Wed, 20 Dec 2023 05:28:38 +0000
Message-ID: <275405.rc1432264700@nixpkgs.nixlore.dev>
In-Reply-To: <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
References: <275405@nixpkgs.nixlore.dev> <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275405#discussion_r1432264700
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hotcrp/default.nix b/pkgs/servers/web-apps/hotcrp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kohler";
> +    repo = "hotcrp";
> +    rev = "v${version}";
> +    hash = "sha256-t3/auUMkMEY0FS2R5xu7NnaC5q2ZHRrpSHnBC7274as=";
> +  };
> +
> +  installPhase = ''

Is this all needed to form a package? Where's `runHook postInstall`

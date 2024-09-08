From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 06:19:18 +0000
Message-ID: <276662.rc1749097428@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749094621@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749094621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749097428
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blivet-gui/package.nix b/pkgs/by-name/bl/blivet-gui/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion { package = blivet-gui; };
> +
> +  meta = with lib; {
> +    description = "GUI tool for storage configuration using blivet library";
> +    homepage = "https://fedoraproject.org/wiki/Blivet";
> +    license = licenses.gpl2Plus;
> +    mainProgram = pname;

Thanks, why is it better to repeat the package name instead of using `pname`?

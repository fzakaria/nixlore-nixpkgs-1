From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: init at 3.4.1
Date: Mon, 22 Jan 2024 19:30:20 +0000
Message-ID: <282975.rc1462315030@nixpkgs.nixlore.dev>
In-Reply-To: <282975.rc1462299804@nixpkgs.nixlore.dev>
References: <282975@nixpkgs.nixlore.dev> <282975.rc1462299804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282975#discussion_r1462315030
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    longDescription = ''
> +      Spotube is an open source, cross-platform Spotify client that
> +      doesn't require Premium nor uses Electron
> +    '';
> +    homepage = "https://spotube.netlify.app/";
> +    license = lib.licenses.bsdOriginal;
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = [ "x86_64-linux" ];

Well, we are only fetching `Spotube-linux-x86_64.deb` from the prebuilt artifacts, so it's only going to work on `x86_64-linux` for now.

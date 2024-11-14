From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: init at 0.2.23
Date: Thu, 14 Nov 2024 01:33:00 +0000
Message-ID: <355105.rc1841401594@nixpkgs.nixlore.dev>
In-Reply-To: <355105.rc1839753621@nixpkgs.nixlore.dev>
References: <355105@nixpkgs.nixlore.dev> <355105.rc1839753621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355105#discussion_r1841401594
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    '';
> +    homepage = "https://emarsden.github.io/dash-mpd-cli/";
> +    downloadPage = "https://github.com/emarsden/dash-mpd-cli/releases";
> +    changelog = "https://github.com/emarsden/dash-mpd-cli/blob/main/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ al3xtjames ];
> +    mainProgram = "dash-mpd-cli";
> +    platforms = platforms.all;

Thanks! I updated the commit to remove  `meta.platforms`.

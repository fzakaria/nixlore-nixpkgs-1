From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteo-qt: init at 3.4
Date: Tue, 05 Nov 2024 15:37:36 +0000
Message-ID: <343502.rc1829573989@nixpkgs.nixlore.dev>
In-Reply-To: <343502.patch.377462189133@nixpkgs.nixlore.dev>
References: <343502@nixpkgs.nixlore.dev> <343502.patch.377462189133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343502#discussion_r1829573989
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pyqt5
> +  ];
> +
> +  pythonImportsCheck = [ "meteo_qt" ];
> +
> +  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
> +
> +  meta = {

Please set either platforms = linux or platforms = unix, depending on where the program can run.

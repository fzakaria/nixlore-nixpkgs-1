From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasmusic-toolbar: init at 1.2.1
Date: Sun, 30 Jun 2024 21:00:35 +0000
Message-ID: <319671.rc1660307879@nixpkgs.nixlore.dev>
In-Reply-To: <319671.patch.4ece7b95fc20@nixpkgs.nixlore.dev>
References: <319671@nixpkgs.nixlore.dev> <319671.patch.4ece7b95fc20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319671#discussion_r1660307879
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasmusic-toolbar/package.nix b/pkgs/by-name/pl/plasmusic-toolbar/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "KDE Plasma widget that shows currently playing song information and provide playback controls.";
> +    homepage = "https://github.com/ccatterina/plasmusic-toolbar";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ HeitorAugustoLN ];

But it is OK to use `with lib.maintainers` here.

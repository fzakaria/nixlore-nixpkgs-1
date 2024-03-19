From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Tue, 19 Mar 2024 12:47:57 +0000
Message-ID: <294716.rc1530298378@nixpkgs.nixlore.dev>
In-Reply-To: <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1530298378
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "iBroadcastMediaServices";
> +    repo = "MediaSyncLiteLinux";
> +    rev = "d0d5caa2a1bb260f8081e4cf49cb0219b123f682";
> +    hash = "sha256-mS2e6zZutSEAr5gCS58t0Nzg8dCJgn/yoFMmbgnIM2I=";
> +    };
> +
> +  buildInputs = [

Move pkg-config and wrapGAppsHook to `nativeBuildInputs`.

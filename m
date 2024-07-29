From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightworks: 2023.2-146240 -> 2023.2-146752
Date: Mon, 29 Jul 2024 00:47:32 +0000
Message-ID: <325764.rc1694390777@nixpkgs.nixlore.dev>
In-Reply-To: <325764.rc1681925033@nixpkgs.nixlore.dev>
References: <325764@nixpkgs.nixlore.dev> <325764.rc1681925033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325764#discussion_r1694390777
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lightworks/default.nix b/pkgs/applications/video/lightworks/default.nix
> @@ -91,7 +116,11 @@ in buildFHSEnv {
> [...]
>      license = lib.licenses.unfree;
> -    maintainers = with lib.maintainers; [ antonxy vojta001 kashw2 ];
> +    maintainers = with lib.maintainers; [
> +      antonxy
> +      vojta001
> +      kashw2
> +    ];
>      platforms = [ "x86_64-linux" ];

Changed.

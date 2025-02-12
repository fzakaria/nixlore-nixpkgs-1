From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Wed, 12 Feb 2025 19:41:24 +0000
Message-ID: <374068.rc1953294830@nixpkgs.nixlore.dev>
In-Reply-To: <374068.rc1952336299@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev> <374068.rc1952336299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#discussion_r1953294830
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json b/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json
> @@ -0,0 +1,7 @@
> +{
> +  "name": "com.8bit.bitwarden",
> +  "description": "Bitwarden desktop <-> browser bridge",
> +  "path": "@out@/bin/desktop_proxy",
> +  "type": "stdio",
> +  "allowed_extensions": ["{446900e4-71c2-419f-a6a7-df9c091e268b}"]

I think we should still keep this. For me, the automatic creation doesn't work since I use Librewolf, as last time I checked they would specifically look for a .mozilla folder.

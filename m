From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Wed, 12 Feb 2025 10:01:11 +0000
Message-ID: <374068.rc1952336299@nixpkgs.nixlore.dev>
In-Reply-To: <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev> <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#discussion_r1952336299
X-GitHub-Login: Aleksanaa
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

It isn't clear where this uuid is taken from and how we can update it if necessary.

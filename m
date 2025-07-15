From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Tue, 15 Jul 2025 13:10:49 +0000
Message-ID: <374068.rc2207438473@nixpkgs.nixlore.dev>
In-Reply-To: <374068.rc1952340033@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev> <374068.rc1952340033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#discussion_r2207438473
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json b/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json
> @@ -0,0 +1,7 @@
> +{
> +  "name": "com.8bit.bitwarden",
> +  "description": "Bitwarden desktop <-> browser bridge",
> +  "path": "@out@/bin/desktop_proxy",

You would have to patch the source code [here](https://github.com/bitwarden/clients/blob/d1f0c40e2f286cbaf670afbfaf587e0e56d7cc95/apps/desktop/src/main/native-messaging.main.ts#L439) to return the absolute path

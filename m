From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-bin: enable for darwin
Date: Sun, 20 Apr 2025 04:06:46 +0000
Message-ID: <400246.rc2051629659@nixpkgs.nixlore.dev>
In-Reply-To: <400246.patch.a1c1c2104fb0@nixpkgs.nixlore.dev>
References: <400246@nixpkgs.nixlore.dev> <400246.patch.a1c1c2104fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400246#discussion_r2051629659
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -39,6 +40,7 @@ let
>      i686-linux = "linux-i686";
>      x86_64-linux = "linux-x86_64";
>      aarch64-linux = "linux-aarch64";
> +    aarch64-darwin = "mac";

is this a universal dmg that could be used for x86 ?

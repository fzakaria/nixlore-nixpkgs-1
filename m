From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-rs: init at 0.16.0-unstable-2024-11-21
Date: Sat, 30 Nov 2024 22:41:57 +0000
Message-ID: <295234.rc1864597247@nixpkgs.nixlore.dev>
In-Reply-To: <295234.patch.ff9420be0064@nixpkgs.nixlore.dev>
References: <295234@nixpkgs.nixlore.dev> <295234.patch.ff9420be0064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295234#discussion_r1864597247
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trojan-rs/package.nix b/pkgs/by-name/tr/trojan-rs/package.nix
> @@ -0,0 +1,32 @@
> +{ fetchFromGitHub
> +, rustPlatform

Please format with the new formatter.

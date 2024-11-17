From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hermit-fb: init at 0-unstable-2024-05-01
Date: Sun, 17 Nov 2024 17:41:06 +0000
Message-ID: <265212.rc1845547094@nixpkgs.nixlore.dev>
In-Reply-To: <265212.patch.cd59ae0c53d9@nixpkgs.nixlore.dev>
References: <265212@nixpkgs.nixlore.dev> <265212.patch.cd59ae0c53d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265212#discussion_r1845547094
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hermit-fb/package.nix b/pkgs/by-name/he/hermit-fb/package.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, rustPlatform

Please format with the new formatter.

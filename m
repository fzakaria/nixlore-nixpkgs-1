From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unarc: init at 0-unstable-2020-06-05
Date: Sun, 17 Nov 2024 16:20:23 +0000
Message-ID: <322687.rc1845513616@nixpkgs.nixlore.dev>
In-Reply-To: <322687.patch.a34426699b71@nixpkgs.nixlore.dev>
References: <322687@nixpkgs.nixlore.dev> <322687.patch.a34426699b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322687#discussion_r1845513616
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unarc/package.nix b/pkgs/by-name/un/unarc/package.nix
> @@ -0,0 +1,42 @@
> +{ stdenv
> +, unstableGitUpdater

Please format with the new formatter.

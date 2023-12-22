From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: init at 20.6.1
Date: Fri, 22 Dec 2023 10:39:48 +0000
Message-ID: <275926.rc1434941375@nixpkgs.nixlore.dev>
In-Reply-To: <275926@nixpkgs.nixlore.dev>
References: <275926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275926#discussion_r1434941375
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alvr/default.nix b/pkgs/applications/misc/alvr/default.nix
> @@ -0,0 +1,36 @@
> +{ lib,

This package currently can't be built, because it's not added to `pkgs/top-level/all-packages.nix`. Alternatively, you could consider putting it in `pkgs/by-name`

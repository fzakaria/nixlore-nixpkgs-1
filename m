From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-rc.1
Date: Sat, 27 Apr 2024 05:37:05 +0000
Message-ID: <306959.rc1581736436@nixpkgs.nixlore.dev>
In-Reply-To: <306959.rc1581144353@nixpkgs.nixlore.dev>
References: <306959@nixpkgs.nixlore.dev> <306959.rc1581144353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306959#discussion_r1581736436
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -61,48 +58,46 @@
>  , serd

Edit - `libcyaml` is still required to upgrade old projects that are still in the yaml format.

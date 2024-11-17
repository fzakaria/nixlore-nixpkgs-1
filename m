From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP hanko: init at 0.9.0
Date: Sun, 17 Nov 2024 16:13:31 +0000
Message-ID: <269840.rc1845512150@nixpkgs.nixlore.dev>
In-Reply-To: <269840.patch.9067b8994e64@nixpkgs.nixlore.dev>
References: <269840@nixpkgs.nixlore.dev> <269840.patch.9067b8994e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269840#discussion_r1845512150
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.9.0";
> +
> +  src = "${fetchFromGitHub {
> +    owner = "teamhanko";
> +    repo = "hanko";
> +    rev = "backend/v${version}";
> +    hash = "sha256-TCbMejq1kVjju+yUtUen+TbqM1vbBa5XZyjqnZXTa1I=";
> +  }}/backend";

use sourceRoot or `cd backend` instead.

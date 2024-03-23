From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 23 Mar 2024 17:26:08 +0000
Message-ID: <287565.rc1536665575@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1485191492@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1485191492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1536665575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/default.nix b/pkgs/servers/pingvin-share/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +let
> +  version = "0.22.0";
> +  src = fetchFromGitHub {
> +    owner = "stonith404";
> +    repo = "pingvin-share";
> +    rev = "v${version}";
> +    hash = "sha256-vQUn2yRelj4j9q5Rkqz305b7Vedv3CSpOh5HMwhWJxs=";

If we move this into the backend package instead of having it in the let in here, then I think the update bot would just work.

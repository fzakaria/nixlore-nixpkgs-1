From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcli: init at 2.0.0
Date: Sat, 25 Nov 2023 18:51:36 +0000
Message-ID: <269666.rc1405200714@nixpkgs.nixlore.dev>
In-Reply-To: <269666.rc1404676157@nixpkgs.nixlore.dev>
References: <269666@nixpkgs.nixlore.dev> <269666.rc1404676157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269666#discussion_r1405200714
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gcli/default.nix b/pkgs/applications/version-management/gcli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "gcli";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "herrhotzenplotz";
> +    repo = "gcli";
> +    rev = version;
> +    sha256 = "sha256-ry+T39gFVPfHazAbv97UFpMIH1Dbbw6tZwsn9V4uRec=";

Another "new" thing I didn't realize, thank you!

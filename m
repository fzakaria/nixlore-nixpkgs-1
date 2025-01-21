From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Tue, 21 Jan 2025 14:19:43 +0000
Message-ID: <374246.rc1923815200@nixpkgs.nixlore.dev>
In-Reply-To: <374246.patch.a20a850011be@nixpkgs.nixlore.dev>
References: <374246@nixpkgs.nixlore.dev> <374246.patch.a20a850011be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374246#discussion_r1923815200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -140,16 +140,16 @@ let
> [...]
> -      rev = "0cc4aa06bf2bef4b05d237c69a5a96b9cd0cb85a";
> -      hash = "sha256-/kHivOgCkY9YdcRRaVgytXal3ChE9xFfGAB0CfFO5ec=";
> +      rev = "7f55c0c26be418d494615afca15218566775c725";
> +      hash = "";
>      } + "/ippicv";
>      files = let name = platform: "ippicv_2021.10.0_${platform}_20230919_general.tgz"; in
>        if effectiveStdenv.hostPlatform.system == "x86_64-linux" then
> -        { ${name "lnx_intel64"} = "606a19b207ebedfe42d59fd916cc4850"; }

No idea what is up with these md5 hashes

From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sirius: 7.4.3 -> 7.5.2
Date: Tue, 30 Jan 2024 10:47:36 +0000
Message-ID: <284975.rc1470996634@nixpkgs.nixlore.dev>
In-Reply-To: <284975.rc1470987299@nixpkgs.nixlore.dev>
References: <284975@nixpkgs.nixlore.dev> <284975.rc1470987299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284975#discussion_r1470996634
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirius/package.nix b/pkgs/by-name/si/sirius/package.nix
> @@ -110,11 +107,12 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>  
>    # Can not run parallel checks generally as it requires exactly multiples of 4 MPI ranks

No, this is something special to Sirius as it wishes to have this multiples of 4 ranks. Idk how to ensure the appropriate number of build cores in the sandbox generally.

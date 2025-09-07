From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tab: re-enable darwin tests
Date: Sun, 07 Sep 2025 15:18:42 +0000
Message-ID: <423882.rc2328726484@nixpkgs.nixlore.dev>
In-Reply-To: <423882.rc2200096741@nixpkgs.nixlore.dev>
References: <423882@nixpkgs.nixlore.dev> <423882.rc2200096741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423882#discussion_r2328726484
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tab/package.nix b/pkgs/by-name/ta/tab/package.nix
> @@ -23,8 +23,6 @@ stdenv.mkDerivation rec {
>  
>    nativeCheckInputs = [ python3 ];
>  
> -  doCheck = !stdenv.hostPlatform.isDarwin;
> -

Yes, you are right 🤦 And now that tests are actually executed, one test indeed fails on Darwin. I was expecting this to be a quick win, and I'm not that familiar with this package, so I'm going to close this PR for now

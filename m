From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tab: re-enable darwin tests
Date: Fri, 11 Jul 2025 08:44:48 +0000
Message-ID: <423882.rc2200096741@nixpkgs.nixlore.dev>
In-Reply-To: <423882.patch.589931453a17@nixpkgs.nixlore.dev>
References: <423882@nixpkgs.nixlore.dev> <423882.patch.589931453a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423882#discussion_r2200096741
X-GitHub-Login: wolfgangwalther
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

I guess we need `doCheck = true;` here.

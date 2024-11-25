From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] boost{184,185}: drop; various: unpin Boost, update
Date: Mon, 25 Nov 2024 14:04:31 +0000
Message-ID: <358919.rc1856673457@nixpkgs.nixlore.dev>
In-Reply-To: <358919.patch.ea4669590bbd@nixpkgs.nixlore.dev>
References: <358919@nixpkgs.nixlore.dev> <358919.patch.ea4669590bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358919#discussion_r1856673457
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
> @@ -24,7 +24,5 @@ in {
>    boost181 = makeBoost ./1.81.nix;
>    boost182 = makeBoost ./1.82.nix;
>    boost183 = makeBoost ./1.83.nix;
> -  boost184 = makeBoost ./1.84.nix;

You didn't delete the file.

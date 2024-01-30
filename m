From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntopng: 5.6 -> 6.0
Date: Tue, 30 Jan 2024 08:34:13 +0000
Message-ID: <284855.rc1470769793@nixpkgs.nixlore.dev>
In-Reply-To: <284855.patch.f2529907aa52@nixpkgs.nixlore.dev>
References: <284855@nixpkgs.nixlore.dev> <284855.patch.f2529907aa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284855#discussion_r1470769793
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndpi/default.nix b/pkgs/development/libraries/ndpi/default.nix
> @@ -12,20 +11,17 @@
>  
>  stdenv.mkDerivation rec {

Consider using the finalAttrs pattern.

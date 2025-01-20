From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serd: 0.32.2 -> 0.32.4
Date: Mon, 20 Jan 2025 18:03:32 +0000
Message-ID: <375252.rc1922733181@nixpkgs.nixlore.dev>
In-Reply-To: <375252.patch.95f46cf70bdc@nixpkgs.nixlore.dev>
References: <375252@nixpkgs.nixlore.dev> <375252.patch.95f46cf70bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375252#discussion_r1922733181
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serd/package.nix b/pkgs/by-name/se/serd/package.nix
> @@ -15,7 +15,7 @@
>  
>  stdenv.mkDerivation rec {

change to finalAttrs pattern while we're at it?

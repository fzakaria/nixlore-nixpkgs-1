From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.15p4 -> 1.9.15p5
Date: Fri, 19 Jan 2024 11:14:32 +0000
Message-ID: <277844.rc1458821216@nixpkgs.nixlore.dev>
In-Reply-To: <277844.patch.66bce6f2a026@nixpkgs.nixlore.dev>
References: <277844@nixpkgs.nixlore.dev> <277844.patch.66bce6f2a026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277844#discussion_r1458821216
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
> @@ -14,11 +14,11 @@
>  
>  stdenv.mkDerivation rec {

What about using the finalAttrs pattern?

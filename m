From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ostree: 2024.10 -> 2025.2
Date: Mon, 14 Apr 2025 07:18:10 +0000
Message-ID: <302813.rc2041551028@nixpkgs.nixlore.dev>
In-Reply-To: <302813.rc2041490879@nixpkgs.nixlore.dev>
References: <302813@nixpkgs.nixlore.dev> <302813.rc2041490879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302813#discussion_r2041551028
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
> @@ -65,15 +64,19 @@ stdenv.mkDerivation rec {
>    ];
>  
>    src = fetchurl {

In the absence of policy saying otherwise, I prefer to use the official distribution method.

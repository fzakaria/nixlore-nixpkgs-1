From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sun, 06 Apr 2025 14:05:15 +0000
Message-ID: <391262.rc2030162135@nixpkgs.nixlore.dev>
In-Reply-To: <391262.rc2029973983@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.rc2029973983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2030162135
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/klog/default.nix b/pkgs/applications/radio/klog/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>    version = "1.3.2";
>  
>    src = fetchurl {
> -    url = "https://download.savannah.nongnu.org/releases/klog/${pname}-${version}.tar.gz";
> +    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";

Why?

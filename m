From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kstars: 3.6.7 -> 3.6.9
Date: Fri, 08 Mar 2024 10:34:44 +0000
Message-ID: <281099.rc1517542971@nixpkgs.nixlore.dev>
In-Reply-To: <281099.rc1485200945@nixpkgs.nixlore.dev>
References: <281099@nixpkgs.nixlore.dev> <281099.rc1485200945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281099#discussion_r1517542971
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -1,36 +1,86 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://kde/stable/kstars/kstars-${version}.tar.xz";
> -    sha256 = "sha256-uEgzvhlHHpXyvi3Djfwg3GmYeZq+r48m7OJFIDARpe4=";
> +  src = fetchFromGitHub {
> +    owner = "KDE";
> +    repo = "kstars";
> +    rev = "b384ced";

> The 3.6.9 version is actually available under https://download.kde.org/stable/kstars/kstars-2.6.9.tar.xz (note the **2**.6.9 instead of **3**.6.9). Upstream ticket: https://bugs.kde.org/show_bug.cgi?id=480853

Aahhhh! ok! Thank you! So, I guess we just have to wait for that to be corrected...

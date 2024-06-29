From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recoll GUI: cannot open query results
Date: Sat, 29 Jun 2024 14:21:41 +0000
Message-ID: <304490.c2198212008@nixpkgs.nixlore.dev>
In-Reply-To: <304490@nixpkgs.nixlore.dev>
References: <304490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304490#issuecomment-2198212008
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the address for the source has changed and it is not updated. 
the correct url with latest version is : https://www.recoll.org/recoll-1.39.1.tar.gz
not the one below
```nix
  src = fetchurl {
    url = "https://www.lesbonscomptes.com/${pname}/${pname}-${version}.tar.gz";
    hash = "sha256-vv2AMt6ufrfxRX2yF28X3E500MYP9hnGfDb3I9RdMVU=";
  };
```

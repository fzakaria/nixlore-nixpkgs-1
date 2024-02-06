From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.qtwebkit: fix build with GCC13 and libxml 2.12
Date: Tue, 06 Feb 2024 04:26:38 +0000
Message-ID: <281422.c1928763374@nixpkgs.nixlore.dev>
In-Reply-To: <281422@nixpkgs.nixlore.dev>
References: <281422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281422#issuecomment-1928763374
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jktjkt, could you replace the patch with this?
```nix
      (fetchpatch {
        name = "qtwebkit-libxml2-api-change.patch";
        url = "https://github.com/WebKit/WebKit/commit/1bad176b2496579d760852c80cff3ad9fb7c3a4b.patch";
        sha256 = "WZEj+UuKhgJBM7auhND3uddk1wWdTY728jtiWVe7CSI=";
      })
```

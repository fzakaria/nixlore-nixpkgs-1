From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmtrans: init at 1.2, libbassmidi: init at 2.4.15.3
Date: Sun, 10 Nov 2024 10:44:50 +0000
Message-ID: <321129.c2466682407@nixpkgs.nixlore.dev>
In-Reply-To: <321129@nixpkgs.nixlore.dev>
References: <321129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321129#issuecomment-2466682407
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds and runs. The help page has a broken version though:

Looks like it's [hardcoded](https://github.com/vgmtrans/vgmtrans/blob/fa629d893e3e107255dbd433787182938e5397b5/CMakeLists.txt#L54-L56)

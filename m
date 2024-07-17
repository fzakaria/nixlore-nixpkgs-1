From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: cannot launch: Segmentation fault
Date: Wed, 17 Jul 2024 09:30:30 +0000
Message-ID: <327860.c2232861125@nixpkgs.nixlore.dev>
In-Reply-To: <327860@nixpkgs.nixlore.dev>
References: <327860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327860#issuecomment-2232861125
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://matrix.to/#/!cacbMwUwsLZ6GKac:nichi.co/$g614RgC4xlu3GtyIPmf1mCBe0VEZmQwt-EKSq1Rj3rw?via=nixos.org&via=nichi.co&via=matrix.org

Seems to be caused by missing `libxcb-icccm.so.4`

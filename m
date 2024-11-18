From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs - ldconfig warnings
Date: Mon, 18 Nov 2024 17:02:17 +0000
Message-ID: <352717.c2483609992@nixpkgs.nixlore.dev>
In-Reply-To: <352717@nixpkgs.nixlore.dev>
References: <352717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352717#issuecomment-2483609992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning was there before the rewrite of fhs in c++ but it was redirected to /dev/null which is now no longer the case.

I fixed it on my end like this https://github.com/NixOS/nixpkgs/commit/a282655717645ea41d2e5bbde271cac11bac1897 but I didn't PR it yet because I just copied some c++ code from stackoverflow and I have literally no idea what I am doing.

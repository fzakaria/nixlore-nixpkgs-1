From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.scipy: 1.11.4 -> 1.12.0
Date: Sun, 21 Jan 2024 07:27:07 +0000
Message-ID: <282506.c1902540899@nixpkgs.nixlore.dev>
In-Reply-To: <282506@nixpkgs.nixlore.dev>
References: <282506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282506#issuecomment-1902540899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runnning now:

```
nom build -Lf. --max-jobs 1 --cores 2 {,pkgsi686Linux.,pkgsCross.{aarch64,armv7l-hf}-multiplatform.}python31{0,1}Packages.scipy
```

From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver fails to build
Date: Thu, 30 Nov 2023 15:40:48 +0000
Message-ID: <271035.c1834023004@nixpkgs.nixlore.dev>
In-Reply-To: <271035@nixpkgs.nixlore.dev>
References: <271035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271035#issuecomment-1834023004
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taht also fails with the same behaviour. I also suspect the other packages mentioned above to have the same root cause. All of them seem to be related to the libva dependency and cmake as far as my limited interpretation skills on nix go at the moment. Here's the logs for the flake build.
[pkgsi686Linux.build.log.txt](https://github.com/NixOS/nixpkgs/files/13514735/pkgsi686Linux.build.log.txt)

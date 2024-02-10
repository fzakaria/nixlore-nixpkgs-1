From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lokinet: fix `gcc-13` build
Date: Sat, 10 Feb 2024 22:15:13 +0000
Message-ID: <287709.c1937266414@nixpkgs.nixlore.dev>
In-Reply-To: <287709@nixpkgs.nixlore.dev>
References: <287709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287709#issuecomment-1937266414
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #281069

That change does not fix the build to work on `gcc-13`, It holds back to `gcc-12`. `nixpkgs` does not support non-current `gcc` all that well and tends to break when `libstdc++` versions get mixed.

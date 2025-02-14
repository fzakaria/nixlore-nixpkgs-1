From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Fri, 14 Feb 2025 12:59:05 +0000
Message-ID: <265771.c2659280085@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#issuecomment-2659280085
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The libsoup error above remains, and will continue to as long as `libsoup_2_4` exists in the dependency chain. We'll need to see if `gssdp` can build with `libsoup3` instead and update it -- or override it here specifically if the change breaks it's dependents

Homebrew builds it with libsoup 3 so I recon it should be possible

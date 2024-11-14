From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Thu, 14 Nov 2024 01:17:41 +0000
Message-ID: <355723.c2475151033@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2475151033
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if we also remove removal of .marker files from buildBazelPackage deps outputs it seems to be building fcitx5-mozc
https://github.com/boltzmannrain/nixpkgs/commit/14d715d10896051c42359923f5e0d930e112dbce on this commit build succeeded, maybe we don't need that hack anymore?

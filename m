From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Mon, 04 Aug 2025 19:54:31 +0000
Message-ID: <354755.c3152140745@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-3152140745
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I think I've found the culprit, the script was slightly off - could you try again, @iniw?

Beautiful! The `-resource-dir` flag is not even required anymore, It Just Works™️.

Also tested on a project of mine that targets desktops instead of microcontrollers and has the toolchain entirely managed by nix, so it's the ideal project for the old, `CPATH`-including, clang-tools. Everything still works great, no regressions.

Ship it \:).

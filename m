From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cataclysm-dda:_0.G_=E2=86=92_0.H,_clean_up_buil?= =?utf-8?q?dInputs,_fix_curses_build?=
Date: Mon, 13 Jan 2025 03:09:25 +0000
Message-ID: <353372.c2586095435@nixpkgs.nixlore.dev>
In-Reply-To: <353372@nixpkgs.nixlore.dev>
References: <353372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353372#issuecomment-2586095435
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Added patch from CleverRaven/Cataclysm-DDA#74229 to stable. Built successfully against current staging-next under x86_64-linux.
* Dropped `Cocoa`/`CoreFoundation` inputs as recommended (without building on darwin)

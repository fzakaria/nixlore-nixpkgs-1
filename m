From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.qtbase: fix Darwin build by removing obsolete patches
Date: Mon, 28 Oct 2024 23:00:44 +0000
Message-ID: <351984.c2442831032@nixpkgs.nixlore.dev>
In-Reply-To: <351984@nixpkgs.nixlore.dev>
References: <351984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351984#issuecomment-2442831032
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds successfully on my `staging` branch and the `otool -l` output looks right; only difference vs. `staging-next` is that `libQt5Core.dylib` links against `/usr/lib/libobjc.A.dylib` for some reason, but that should be harmless and might even be more correct. This should be ready to go. We should do the same thing for Qt 6, but that build didn’t break, so it’s not as urgent.

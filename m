From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] xar: cannot build on x86_64-linux
Date: Wed, 30 Oct 2024 20:20:19 +0000
Message-ID: <352453.c2448288254@nixpkgs.nixlore.dev>
In-Reply-To: <352453@nixpkgs.nixlore.dev>
References: <352453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352453#issuecomment-2448288254
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tie ported it to Linux in https://github.com/NixOS/nixpkgs/pull/329721. I guess they added more use of macOS APIs in the version bump. I’ll see if I can take a look.

Out of curiosity, what do you use that depends on this on Linux?

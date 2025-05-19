From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Mon, 19 May 2025 14:59:43 +0000
Message-ID: <408710.c2891355143@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#issuecomment-2891355143
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I adjusted the other PR to not depend on `pkgsStatic` already, so it’s just a matter now of what we prefer. Both approaches (if this one is modified to not break things) will fix common cases and have others continue to silently behave weirdly or start silently behaving weirdly.

From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 15:55:23 +0000
Message-ID: <413937.c2940564655@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940564655
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC I asked @getchoo (who maintains gitbutler) whether we should set these by default and he was against it because it a) incurs a big performance penalty and b) isn't always problematic for all systems. For me maybe we should just document this under the Nixpkgs manual that this is a known upstream bug, and how to mitigate it

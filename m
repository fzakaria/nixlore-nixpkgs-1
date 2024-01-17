From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: add mingw32 support
Date: Wed, 17 Jan 2024 20:27:33 +0000
Message-ID: <281590.c1896637943@nixpkgs.nixlore.dev>
In-Reply-To: <281590@nixpkgs.nixlore.dev>
References: <281590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281590#issuecomment-1896637943
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

I wonder why `mesonEmulatorHook` doesn't work, though. Probably Wine doesn't work without X server?

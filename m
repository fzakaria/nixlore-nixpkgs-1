From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.2.3 -> 1.3.0
Date: Sun, 03 Dec 2023 15:06:35 +0000
Message-ID: <268583.c1837510468@nixpkgs.nixlore.dev>
In-Reply-To: <268583@nixpkgs.nixlore.dev>
References: <268583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268583#issuecomment-1837510468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this update to unblock meson-python on Python 3.12 in #271586.

Specifically this patch: https://github.com/mesonbuild/meson/commit/20bcca39726803aba56fcc388332622d70605e1a

Not sure what we need to try before getting it merged.

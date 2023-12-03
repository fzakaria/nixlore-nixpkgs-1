From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.2.3 -> 1.3.0
Date: Sun, 03 Dec 2023 15:15:15 +0000
Message-ID: <268583.c1837512752@nixpkgs.nixlore.dev>
In-Reply-To: <268583@nixpkgs.nixlore.dev>
References: <268583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268583#issuecomment-1837512752
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a big build with it (all of Spectrum) and everything on the Nixpkgs side seemed fine.  I found https://github.com/mesonbuild/meson/issues/12585 but it's pretty niche (affects pkgsStatic + rust — I'm not sure we even have any packages using Meson and Rust that build statically in Nixpkgs).

From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.2.8 -> 0.3.1
Date: Sat, 25 Nov 2023 18:43:08 +0000
Message-ID: <264957.c1826395837@nixpkgs.nixlore.dev>
In-Reply-To: <264957@nixpkgs.nixlore.dev>
References: <264957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264957#issuecomment-1826395837
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of xcb crate that lapce currently transitively depends on won't build in the sandbox without kludges, it insists on writing to the source directory.

I believe the latest xcb crate has already fixed this, but things still depend on the old version.

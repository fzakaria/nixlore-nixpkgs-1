From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Sun, 12 Oct 2025 11:23:05 +0000
Message-ID: <377643.c3394195125@nixpkgs.nixlore.dev>
In-Reply-To: <377643@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#issuecomment-3394195125
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm honestly not too sure about the `withOptionals` argument I require here, because `lmms` without the optional dependencies doesn't even has ALSA support, but at the same time, packing a wine derivation seems quite expensive for a package. So defining the limits of "optional" for a NixOS package seems tough here for me.

How about providing the necessary support by default and offering an lmms-minimal package without Wine or other dependencies?

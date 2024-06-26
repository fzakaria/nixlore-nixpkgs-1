From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.0 -> 1.4.1
Date: Wed, 26 Jun 2024 11:44:58 +0000
Message-ID: <316178.c2191488376@nixpkgs.nixlore.dev>
In-Reply-To: <316178@nixpkgs.nixlore.dev>
References: <316178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316178#issuecomment-2191488376
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the Darwin stdenv bootstrap requires Meson (for libiconv and system_cmds), if it gets to the point where ofborg times out building LLVM, then it was able to successfully build Meson on Darwin.

Looking at the logs, it appears that was the case here.

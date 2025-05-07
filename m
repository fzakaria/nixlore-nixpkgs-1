From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp, darwin.linux-builder: fix DNS resolution using libslirp on MacOS
Date: Wed, 07 May 2025 04:37:25 +0000
Message-ID: <398952.c2857014674@nixpkgs.nixlore.dev>
In-Reply-To: <398952@nixpkgs.nixlore.dev>
References: <398952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398952#issuecomment-2857014674
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`diffoscope` is broken because of `fpc` on x86_64-darwin.

`fdroidserver` depends on `libvirt` python bindings.

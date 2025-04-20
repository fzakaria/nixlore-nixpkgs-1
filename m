From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgmstream: disable CELT support on non-x86_64
Date: Sun, 20 Apr 2025 07:43:26 +0000
Message-ID: <399984.c2817045723@nixpkgs.nixlore.dev>
In-Reply-To: <399984@nixpkgs.nixlore.dev>
References: <399984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399984#issuecomment-2817045723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled celt support completely outside of x86_64-linux. due to how outdated the vendored copy of autotools is, it is surprising it works at all even on the at the time very recent x86_64 platform

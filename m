From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: fix build user takeover patch
Date: Mon, 04 Nov 2024 00:09:53 +0000
Message-ID: <353533.c2453633496@nixpkgs.nixlore.dev>
In-Reply-To: <353533@nixpkgs.nixlore.dev>
References: <353533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353533#issuecomment-2453633496
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, I forgot to remove my original patches override (https://github.com/NixOS/nixpkgs/issues/353471) from my NixOS config, which was removing the fixes. Confirmed the check passes now.

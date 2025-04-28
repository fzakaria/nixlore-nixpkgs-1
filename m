From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.14.3-zen1 -> 6.14.4-zen1, linuxKernel.kernels.linux_lqx: 6.14.3-lqx1 -> 6.14.4-lqx1
Date: Mon, 28 Apr 2025 09:03:28 +0000
Message-ID: <402117.r2798592088@nixpkgs.nixlore.dev>
In-Reply-To: <402117@nixpkgs.nixlore.dev>
References: <402117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402117#pullrequestreview-2798592088
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

One recommendation: Add the backport-release tag for the latest release. That way, users of NixOS Stable also get the new update. Can't add it right now, because I'm on my phone.

Reviewed-by: JerrySM64 <JerrySM64@users.noreply.github.com>

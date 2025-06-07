From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Sat, 07 Jun 2025 00:23:10 +0000
Message-ID: <412648.c2951290870@nixpkgs.nixlore.dev>
In-Reply-To: <412648@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#issuecomment-2951290870
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that purely a configuration complaint? Does your offload system still work as expected?

If NVIDIA Offload still works with those duplicate identifiers and Section, what is the problem since no defaults are changed in this PR, it's better to document a possible solution then none at all?

Anyway, I'd defer to whoever's maintaining the module nowadays, I no longer use NixOS so most of everything I'm saying is from recall.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch{,-ui,ebpf}: is very broken
Date: Wed, 25 Jun 2025 19:42:18 +0000
Message-ID: <419093.c3005936868@nixpkgs.nixlore.dev>
In-Reply-To: <419093@nixpkgs.nixlore.dev>
References: <419093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419093#issuecomment-3005936868
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First step within nixpkgs to cleaning up audit: https://github.com/NixOS/nixpkgs/pull/420001
audit really should be built with `libcap_ng` compiled in (it currently is not). But, for me to feel confident, i first wanted to clean up `libcap_ng`.

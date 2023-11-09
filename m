From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgo: 0.5.3 -> 0.5.4
Date: Thu, 09 Nov 2023 19:17:16 +0000
Message-ID: <266387.c1804458000@nixpkgs.nixlore.dev>
In-Reply-To: <266387@nixpkgs.nixlore.dev>
References: <266387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266387#issuecomment-1804458000
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://hydra.nixos.org/build/238891982. The failure on 0.5.3 seems to be due to a pinning test of a pointer to memory. This strikes me as flaky, but i am able to reproduce the error locally. LGTM

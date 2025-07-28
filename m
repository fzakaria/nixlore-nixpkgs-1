From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: set color default to dark background
Date: Mon, 28 Jul 2025 17:55:32 +0000
Message-ID: <348776.c3128371098@nixpkgs.nixlore.dev>
In-Reply-To: <348776@nixpkgs.nixlore.dev>
References: <348776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348776#issuecomment-3128371098
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @alyssais @globin allow backport thiss patches from upstream?
- [iproute2,1/2] color: Assume background is dark if unknown
https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=cc0f1109d286
- [iproute2,2/2] color: Do not use dark blue in dark-background palette
https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=46a4659313c2

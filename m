From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open62541: 1.3.10 -> 1.4.1
Date: Mon, 06 May 2024 10:17:17 +0000
Message-ID: <309053.c2095641825@nixpkgs.nixlore.dev>
In-Reply-To: <309053@nixpkgs.nixlore.dev>
References: <309053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309053#issuecomment-2095641825
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the suggested changes to `meta.platforms` from #233437, since some unit tests fail on Darwin.

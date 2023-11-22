From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Wed, 22 Nov 2023 22:17:15 +0000
Message-ID: <266456.c1823576344@nixpkgs.nixlore.dev>
In-Reply-To: <266456@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#issuecomment-1823576344
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are those acceptable changes?

I think this is fine. It's still overrideable, it just requires a bit more effort. And there is always the possibility to change this later

@ofborg build hare hare.passthru.tests harec harec.passhtru.tests

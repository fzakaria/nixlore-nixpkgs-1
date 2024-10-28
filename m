From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cx-freeze: revert disable check from #340104
Date: Mon, 28 Oct 2024 14:26:52 +0000
Message-ID: <349213.c2441745501@nixpkgs.nixlore.dev>
In-Reply-To: <349213@nixpkgs.nixlore.dev>
References: <349213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349213#issuecomment-2441745501
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `easyabc` is stuck with Python 3.9. Adding an override for `cx-freeze` (primarily for ignoring the supported Python releases) there would be needed at one point in the future. 

I understand what youre saying, though upstream at the moment explicitly marks compatibility with older python versions. I think it should be fine to leave this as is until upstream eventually breaks compatibility, in which case we can perform the override as needed.

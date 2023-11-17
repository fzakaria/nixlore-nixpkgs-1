From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hledger-utils
Date: Fri, 17 Nov 2023 07:58:18 +0000
Message-ID: <267682.c1815897811@nixpkgs.nixlore.dev>
In-Reply-To: <267682@nixpkgs.nixlore.dev>
References: <267682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267682#issuecomment-1815897811
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah wait, that test is actually version dependent. For old hledger, that test is OK, for new hledger, it should be skipped. I have to incorporate that logic in the test. In my CI, I apparently only test against Debians old hledger.

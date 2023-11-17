From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hledger-utils
Date: Fri, 17 Nov 2023 08:59:53 +0000
Message-ID: <267682.c1815980443@nixpkgs.nixlore.dev>
In-Reply-To: <267682@nixpkgs.nixlore.dev>
References: <267682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267682#issuecomment-1815980443
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the test for recent hledger in latest master: https://gitlab.com/nobodyinperson/hledger-utils/-/commit/6047a168507d5fa79dcb9332aafe96a64a8a9c1d

Now I have to figure out how to test that against nixpkgs.

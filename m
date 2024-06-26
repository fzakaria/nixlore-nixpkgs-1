From: "aryanjassal" <aryanjassal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.flax`
Date: Wed, 26 Jun 2024 06:59:11 +0000
Message-ID: <322586.c2190958644@nixpkgs.nixlore.dev>
In-Reply-To: <322586@nixpkgs.nixlore.dev>
References: <322586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322586#issuecomment-2190958644
X-GitHub-Login: aryanjassal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error (and the code shat generates it) specifically mention that the dependency is not available for python 3.12, so that's impossible for you to have the same error with python311Packages.

Ah, I wasn't clear in the description. I get a similar error, but with python311Packages instead of 312. I will update thr issue to better reflect this

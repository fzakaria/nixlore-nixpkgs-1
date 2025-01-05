From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: bitcoind: custom dataDir must be string
Date: Sun, 05 Jan 2025 10:05:28 +0000
Message-ID: <369885.c2571571513@nixpkgs.nixlore.dev>
In-Reply-To: <369885@nixpkgs.nixlore.dev>
References: <369885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369885#issuecomment-2571571513
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the bug here? If you use a path literal it is converted to a store path which, as expected, can't be written to.

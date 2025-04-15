From: "Siegema" <Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Tue, 15 Apr 2025 00:16:52 +0000
Message-ID: <398562.c2803390028@nixpkgs.nixlore.dev>
In-Reply-To: <398562@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#issuecomment-2803390028
X-GitHub-Login: Siegema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the test cases they're running their tests from a makefile so when I did `make tests`. Their tests require a proper poetry environment, it also tries to install poetry. How deep down the rabbit hole do we go? Do I write custom checkphases and do I start doing things so I can fit the tests in?

I'm already doing the python check inputs. I was checking the other packages for an example but I'm not finding them.

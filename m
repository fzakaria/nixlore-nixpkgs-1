From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lua-language-server-3.11.1 x86_64-darwin
Date: Thu, 10 Oct 2024 14:27:18 +0000
Message-ID: <347742.c2405248250@nixpkgs.nixlore.dev>
In-Reply-To: <347742@nixpkgs.nixlore.dev>
References: <347742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347742#issuecomment-2405248250
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why it can't find ditto, it is marked as a build input.

But something is definitely not right, on hydra it times out after 2h 37m when running bee.lua tests: https://hydra.nixos.org/build/274693787.
Previous successful builds took 1-2 minutes.

I don't have a darwin machine to test with, should we disable tests?

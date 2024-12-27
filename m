From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly 2024.11.18 (and therefore watchman) stopped compiling on darwin
Date: Fri, 27 Dec 2024 11:37:13 +0000
Message-ID: <368501.c2563610352@nixpkgs.nixlore.dev>
In-Reply-To: <368501@nixpkgs.nixlore.dev>
References: <368501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368501#issuecomment-2563610352
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think let’s disable the tests on LLVM for now and revert it in `staging`; will try to put up a PR for that soon if nobody beats me to it. Sorry for being absent when this broke during `staging-next` or I’d have made sure it got fixed.

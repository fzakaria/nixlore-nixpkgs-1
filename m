From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-utils: init at 3.1.1
Date: Thu, 24 Apr 2025 22:02:07 +0000
Message-ID: <401219.c2828962834@nixpkgs.nixlore.dev>
In-Reply-To: <401219@nixpkgs.nixlore.dev>
References: <401219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401219#issuecomment-2828962834
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's hold off on testing for a second; it's not entirely trivial, seeing as `gz-cmake` provides the testing and documentation functionality, but does not actually provide the libraries and binaries that would generate these.
I think I'll add them in a follow-up PR, which will be easier when a package that uses `gz-cmake` has been merged.

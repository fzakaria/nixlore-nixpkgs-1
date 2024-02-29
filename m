From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm-16.0.6
Date: Thu, 29 Feb 2024 18:53:02 +0000
Message-ID: <284056.c1971762616@nixpkgs.nixlore.dev>
In-Reply-To: <284056@nixpkgs.nixlore.dev>
References: <284056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284056#issuecomment-1971762616
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm blocked on x86_64-darwin by this silly issue. We already skip one test in this suite; it does no harm to skip this one, for much the same reasons (the exact filesystem on which this test is run is noisier than desired). Since the test failure causes the whole derivation to fail, it's more severe than just a flaky test.

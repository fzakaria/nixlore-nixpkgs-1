From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 16 Jul 2024 12:49:35 +0000
Message-ID: <325844.c2230809723@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2230809723
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would probably have helped my patience for running the whole build again to see how the tests are breaking last longer 🙃

Anyway, I’m sorry for stepping on your toes here; I just wanted to make sure the `x86_64-darwin` channel wasn’t missing a huge number of packages in the short term. I do approve of running test suites where we can, I just exceeded the time I wanted to allocate to these specific failures since they weren’t being run at all until very recently anyway. Thanks for your work on this; I’d definitely be happy to be cc’d on any improvements you make for review and testing locally.

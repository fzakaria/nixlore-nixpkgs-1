From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud30: 30.0.2 -> 30.0.4
Date: Thu, 12 Dec 2024 15:42:29 +0000
Message-ID: <364566.c2539321412@nixpkgs.nixlore.dev>
In-Reply-To: <364566@nixpkgs.nixlore.dev>
References: <364566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364566#issuecomment-2539321412
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to test this as well, more coverage in actual environments is always good here. Perhaps this evening.

Also, why didn't you update nextcloud28?

Also, do note that the package itself is super boring: it's basically PHP code copied into an out-path with meta attached to it (and patches from time to time). So for testing, you want to run the test-suite at the very least.

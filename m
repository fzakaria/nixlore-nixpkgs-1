From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 10.0.1 -> 10.0.2
Date: Fri, 21 Mar 2025 14:41:02 +0000
Message-ID: <391862.c2743569302@nixpkgs.nixlore.dev>
In-Reply-To: <391862@nixpkgs.nixlore.dev>
References: <391862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391862#issuecomment-2743569302
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the above failing test should be disabled, because it requires network access and thus would not work inside the NixOS sandbox.

Thanks! We came to the same conclusion in the Forgejo Development matrix channel. It's successfully passing on my local buid, I'm going to push another commit to this branch to remove two unused tests after validating that passes and then will mark as ready for review!

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.keep: refactor
Date: Sat, 09 Nov 2024 22:12:32 +0000
Message-ID: <354697.c2466478799@nixpkgs.nixlore.dev>
In-Reply-To: <354697@nixpkgs.nixlore.dev>
References: <354697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354697#issuecomment-2466478799
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even better would be to clearly split the "refactor" from the "fix" in two separate commits.

And.. one more important consideration, in general: What if the fix turns out to be bad and we'll need to revert it? Then it's much better to have it separated, because the refactor will not go away with it automatically, but will stay.

Now, this might not at all be the case here, the fix could be simple enough... but it's a mindset about how to split up commits.

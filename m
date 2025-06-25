From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: input-leap
Date: Wed, 25 Jun 2025 18:27:11 +0000
Message-ID: <400513.c3005746048@nixpkgs.nixlore.dev>
In-Reply-To: <400513@nixpkgs.nixlore.dev>
References: <400513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400513#issuecomment-3005746048
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Apologies if this is inappropriate... just dipping my toes in here)
> 
> It seems like the commit has been merged into 3.0.3 upstream, so nixpkgs just needs to be bumped to the new version.

@FTWynn You're good. Thanks for reminding me to bump Input Leap in Nixpkgs - appreciated.

Yes, we now have v3.0.3, so please see: https://github.com/NixOS/nixpkgs/pull/419991 as a fix.

Once it's merged, I can then backport to 25.05 - and we can then close this issue.

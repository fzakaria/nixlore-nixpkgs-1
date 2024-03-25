From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: 0.8.1 -> 0.8.2
Date: Mon, 25 Mar 2024 10:02:27 +0000
Message-ID: <298720.c2017630863@nixpkgs.nixlore.dev>
In-Reply-To: <298720@nixpkgs.nixlore.dev>
References: <298720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298720#issuecomment-2017630863
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really see the point of blocking a version bump for a missing meta attribute.
> 
> see #298795

You're absolutely right. However, we could see the thing from another perspective. If every time a contributor update a derivation and fix minor things here and there, it would definitely be a good thing (like it's done in here with the change from `sha256` to `hash`).
Also, the change I request is trivial and doesn't block anything.

In the meantime, I see that you've opened a new PR, I'm going to merge them both now.

Thanks for your understanding.

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: refine the Overriding chapter of the Nixpkgs manual
Date: Fri, 10 Nov 2023 07:32:59 +0000
Message-ID: <266373.c1805233321@nixpkgs.nixlore.dev>
In-Reply-To: <266373@nixpkgs.nixlore.dev>
References: <266373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266373#issuecomment-1805233321
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I admit that the motivation to introduce this two terms came from the difficulties encountered when documenting `lib.applyToVariable`, which sounds like putting the cart before the horse.

We could refer to such an of attribute set as "an overridable attribute set", and such attribute as "the attribute that performs overriding". It's also sensible to prioritize package overriding over the general concept of overriding.

I'll close this PR to preserve the discussion. (It would be confusing for people who follow the discussion thread if the changes are forcefully overwritten.)

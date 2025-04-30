From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: remove useFetchCargoVendor
Date: Wed, 30 Apr 2025 09:37:42 +0000
Message-ID: <402152.c2841393327@nixpkgs.nixlore.dev>
In-Reply-To: <402152@nixpkgs.nixlore.dev>
References: <402152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402152#issuecomment-2841393327
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant I should not be against anyone adding `useFetchCargoVendor`, not recommending anyone to use it. Consideration of backporting is fair but if there's not a specific need for it, I would rather want to see they just not adding it.

At the same time, we are closer to the release of 25.05, and we have actually abandoned `useFetchCargoVendor` in this release, so it is more reasonable to remove it in the documentation.

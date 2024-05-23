From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: API surface and deprecation policy
Date: Thu, 23 May 2024 07:03:05 +0000
Message-ID: <295036.c2126375939@nixpkgs.nixlore.dev>
In-Reply-To: <295036@nixpkgs.nixlore.dev>
References: <295036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295036#issuecomment-2126375939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope we can discuss this again.

The current problem has two aspects: on the one hand, we have no rules for reference to decide when a package can be deprecated or removed; on the other hand, our current handling of deprecation and removal is actually very crude and not automated enough.

The previous discussion of yuzu revealed this: do we really need to immediately remove packages that are obsolete but are still used by a lot of users? Can't we give them time to migrate? On the other hand, such treatment is often only available to popular software, while less popular packages are just lying there, and no one cares about them, even if some of them have been in a state of build failure for a long time.

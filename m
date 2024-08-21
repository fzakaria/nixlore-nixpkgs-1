From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: remove rob
Date: Wed, 21 Aug 2024 01:50:26 +0000
Message-ID: <335500.c2300119937@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500#issuecomment-2300119937
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not a fan that the same commit also did a bunch of reformatting.

The formatting is required. But since there are too few packages here, I will split  the things.

> Also why weren't they also remove from the maintainers list?

I feel this is not needed. Also it is a bit problematic for packages maintained by multiple silently-retired maintainers. It is better to do this in another round.

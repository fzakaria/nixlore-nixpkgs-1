From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 13:56:15 +0000
Message-ID: <425040.c3197051338@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3197051338
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the intent of subscribing to a notification.

FWIW, "notifications" is something that we don't have good tools for, yet - in other areas as well. Maintainer pings in PRs are still rudimentary. A lot of people would like to receive notifications about build failures for their packages once they surface on hydra. People would like to be notified about breaking changes in NixOS in advance. And yes, it would also be great to be notified about additions of new packages you're interested in, no doubt about that.

Considering notifications about new packages, you'd need some kind of list of *all existing packages*, before you can subscribe to some for when they are added to Nixpkgs. That package list is probably Repology. I couldn't immediately find a feature of theirs to subscribe to these kinds of notifications, though. But that seems like the right level to solve this on, to me.

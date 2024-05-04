From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.11] opentofu: 1.6.2 -> 1.7.0
Date: Sat, 04 May 2024 11:02:59 +0000
Message-ID: <308579.c2094121132@nixpkgs.nixlore.dev>
In-Reply-To: <308579@nixpkgs.nixlore.dev>
References: <308579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308579#issuecomment-2094121132
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First sentence of the changelog:

> The default of `use_legacy_workflow` changed to `false` and is now deprecated.

The default changing _is itself_ a potentially breaking change. This is why they mention it in the "Upgrade notes". People need to know they can more-or-less blindly stay up to date on the stable branch and it won't break any of their stuff. The fact that there is an "Upgrade notes" at all is usually a good indicator that we shouldn't just be blindly upgrading people.

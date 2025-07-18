From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.25 -> 0.25.1
Date: Fri, 18 Jul 2025 10:07:59 +0000
Message-ID: <422916.c3088897768@nixpkgs.nixlore.dev>
In-Reply-To: <422916@nixpkgs.nixlore.dev>
References: <422916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422916#issuecomment-3088897768
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoconf doesn't see a lot of upstream maintenance, so "upcoming" could be quite far in the future to even get those changes reviewed.  The alternative is keeping gettext outdated, applying non-upstream autoconf patches we don't have anybody very qualified to review, or leaving all those packages broken indefinitely.

The patches I'm referring to are at https://savannah.gnu.org/support/index.php?111272.  Still no response from upstream.

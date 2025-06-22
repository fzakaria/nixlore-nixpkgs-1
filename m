From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: listen to all ipv6 when enabled
Date: Sun, 22 Jun 2025 14:37:26 +0000
Message-ID: <418904.r2948214861@nixpkgs.nixlore.dev>
In-Reply-To: <418904@nixpkgs.nixlore.dev>
References: <418904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418904#pullrequestreview-2948214861
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Have you checked whether this is an actual problem?

All of my vhosts have `::0` as IPv6 listen address and `ss -ntpl` shows me `[::]:443`, as expected.

At the end of the day, `::` is a shorthand for consecutive zeroes separated by a single colon anyways making both expressions equivalent.

Correct me if I'm wrong, but to me it seems as if there's nothing to fix here.

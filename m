From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Enable IPv6 by default
Date: Mon, 02 Dec 2024 12:34:28 +0000
Message-ID: <361016.c2511422770@nixpkgs.nixlore.dev>
In-Reply-To: <361016@nixpkgs.nixlore.dev>
References: <361016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361016#issuecomment-2511422770
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered #258424 where IPv6 was explicitly disabled. This doesn't make sense and IMHO shouldn't have been done on that PR.

@SuperSandro2000 Since it wasn't mentioned in that PR, do you recall the reasoning behind disabling IPv6?

> But do you support enabling nss modules by default as well? I'll update the PR accordingly.

I would prefer another PR since IPv6 support itself should be less controversial.

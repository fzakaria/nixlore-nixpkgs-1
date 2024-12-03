From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Enable IPv6 by default
Date: Tue, 03 Dec 2024 15:29:19 +0000
Message-ID: <361016.c2514885846@nixpkgs.nixlore.dev>
In-Reply-To: <361016@nixpkgs.nixlore.dev>
References: <361016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361016#issuecomment-2514885846
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 But as far as I understand the problem is NSS and not IPv6 support per se in Avahi, right? That's why I was advocating to split NSS into a different PR. IPv6 support shouldn't trigger the problem you encountered when only `nssmdns4` is enabled as far as I understand it - please correct me if I'm wrong here. Note that we are not enabling NSS here.

I would personally love to have IPv6 support enabled for all applications we ship by default.

From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.9.2 -> 5.10
Date: Sat, 15 Feb 2025 20:18:24 +0000
Message-ID: <382341.c2661086960@nixpkgs.nixlore.dev>
In-Reply-To: <382341@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341#issuecomment-2661086960
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a PR to remove `django-allauth-2fa` #382406 It was unused and therefore should not cause this build to fail. The packets are abundant because `django-allauth` now contains 2fa support itself. I've already talked with @DerDennisOP and he does not need the packet anymore, so this should be fine.

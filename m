From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] netbox: 4.1.3 -> 4.1.10
Date: Wed, 25 Dec 2024 22:37:14 +0000
Message-ID: <368036.c2562014458@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036#issuecomment-2562014458
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot! There are quite a few packages that fail during `nixpkgs-review` (which I didn't manage to finish, my laptop run out of memory).

I'm also not quite sure if we should be doing separate `rq2` and `django-rq3` packages, this method is usually reserved if all versions are supported upstream. This could lead to other packges using outdated / unsupported dependencies versions. Tagging @mweinelt for guidance and as maintainer of the `django-rq` packages and other Python packages.

I can confirm that NetBox tests passes, though!

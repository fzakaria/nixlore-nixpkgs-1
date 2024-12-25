From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] netbox: 4.1.3 -> 4.1.10
Date: Wed, 25 Dec 2024 02:05:27 +0000
Message-ID: <368036.c2561545800@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036#issuecomment-2561545800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting to draft, 4.10 requires a thorough update of dependencies. At least django-rq (due to rq) had major version bump with breaking changes.

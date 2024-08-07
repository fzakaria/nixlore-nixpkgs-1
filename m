From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Wed, 07 Aug 2024 06:05:39 +0000
Message-ID: <332733.c2272685729@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#issuecomment-2272685729
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm understanding this right, this PR would add the ability for the user to override via `overrideAttrs` inside their config and define a specific set of arguments that are sent to the bilibili instead of creating an alias?

If that's the case I don't see any issue with accepting this PR.

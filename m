From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SearXNG service: "Special Queries" preferences page is blank
Date: Tue, 11 Jun 2024 12:37:59 +0000
Message-ID: <319040.c2160658218@nixpkgs.nixlore.dev>
In-Reply-To: <319040@nixpkgs.nixlore.dev>
References: <319040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319040#issuecomment-2160658218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While investigating this problem I noticed that the `lib/python3.11/site-packages/searx/answerers` directory is blank (save for `__init__.py` and `__pycache__`) while this directory should have something in [the same upstream commit](https://github.com/searxng/searxng/tree/18fb701be225560b3fb1011cc533f785823f26a4/searx/answerers). I'm not sure if this is related.

Good catch! I think they are missing the __init__.py. Let me test that out.

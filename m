From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipass: fix submodule fetching
Date: Mon, 20 Nov 2023 09:04:43 +0000
Message-ID: <268557.c1818499520@nixpkgs.nixlore.dev>
In-Reply-To: <268557@nixpkgs.nixlore.dev>
References: <268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268557#issuecomment-1818499520
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, okay I see that won't work either. I was taking a look around at some similar issues earlier and came up with the following that seems to work:

https://github.com/NixOS/nixpkgs/compare/master...jnsgruk:nixpkgs:fix-multipass-build-submodule-fail

@RaitoBezarius does that seem like a reasonable workaround?

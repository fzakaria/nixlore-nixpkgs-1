From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix: only substitute ERTS for escript builds in rebar3Relx
Date: Wed, 08 Nov 2023 09:56:23 +0000
Message-ID: <266215.c1801470880@nixpkgs.nixlore.dev>
In-Reply-To: <266215@nixpkgs.nixlore.dev>
References: <266215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266215#issuecomment-1801470880
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/beam just so you are aware.

@outfoxxed could we add a comment to the tune of
"""
Release will generate a binary which will cause a read null byte failure
""'
And a reference to the issue
?

Thanks a lot for this, this looks good to me. Ill wait 24h to see if anyone from the beam team has any other input.

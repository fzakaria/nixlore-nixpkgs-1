From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: enable tests
Date: Fri, 23 Aug 2024 23:10:26 +0000
Message-ID: <336883.c2307911868@nixpkgs.nixlore.dev>
In-Reply-To: <336883@nixpkgs.nixlore.dev>
References: <336883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336883#issuecomment-2307911868
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that #326353 doesn’t happen when `PYTHONPATH` is unset, though I don’t really understand what the problem was. Is this a reasonable solution, or is there a more conventional way to resolve this?

Your `$PYTHONPATH` shouldn't be set. If it is you have to expect that things break because you're mixing two ways of installing Python modules.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 15:23:50 +0000
Message-ID: <350654.c2432612608@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2432612608
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understand the problem you describes.
> What the difference you see if the downstream python package depends on ruff python wrapper instead of directly on ruff?

I was scared that suddenly, a lot of (potentially breaking) python packages would depend on `ruff`.
But for now, it does not look like a big deal.

I am fine with the implementation too.

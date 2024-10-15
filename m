From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 4.0.3 -> 4.1.0
Date: Tue, 15 Oct 2024 08:30:18 +0000
Message-ID: <348410.c2413231776@nixpkgs.nixlore.dev>
In-Reply-To: <348410@nixpkgs.nixlore.dev>
References: <348410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348410#issuecomment-2413231776
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could do a "touch py.typed" in the buildbot main module?
> 
> Do you want one in the worker as well?

Yes, we that should also now fully type check.

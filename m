From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xsdata: 23.8 -> 24.1
Date: Fri, 12 Jan 2024 09:48:29 +0000
Message-ID: <280298.c1888767483@nixpkgs.nixlore.dev>
In-Reply-To: <280298@nixpkgs.nixlore.dev>
References: <280298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280298#issuecomment-1888767483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It is however called using subprocess.run() rather than imported.
> 
> So, I'm not sure if I'm missing something (I really need to sleep now), but isn't the subprocess call the reference that got patched in this PR?

It's also listed in `pyproject.toml`.

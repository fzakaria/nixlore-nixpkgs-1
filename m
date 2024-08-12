From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pinocchio: fix strict deps
Date: Mon, 12 Aug 2024 13:46:23 +0000
Message-ID: <334116.c2284039725@nixpkgs.nixlore.dev>
In-Reply-To: <334116@nixpkgs.nixlore.dev>
References: <334116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334116#issuecomment-2284039725
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so maybe we should propagate from there ?
> Otherwise I guess we would have to do this on every reverse dep of eigenpy,

Counter-take: propagating the build platform's packages is considerably less useful/reusable than propagating host platform's packages, and maybe we should just list `python` as a native build tool for packages that need it and are outside the python3Packages package set?

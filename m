From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is the default docker version still at 24?
Date: Thu, 25 Jul 2024 16:06:16 +0000
Message-ID: <328275.c2250822618@nixpkgs.nixlore.dev>
In-Reply-To: <328275@nixpkgs.nixlore.dev>
References: <328275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328275#issuecomment-2250822618
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is basically this: https://github.com/moby/moby/pull/46772

Quoting a recent comment in that PR:
> Right now we're in the fun state where I, a Moby maintainer and Docker employee, don't even know which versions are actively "supported" which isn't a great state to be in.

From: "efirestone" <efirestone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Python2 compatible version of chardet
Date: Mon, 14 Oct 2024 17:07:07 +0000
Message-ID: <348428.c2411808450@nixpkgs.nixlore.dev>
In-Reply-To: <348428@nixpkgs.nixlore.dev>
References: <348428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348428#issuecomment-2411808450
X-GitHub-Login: efirestone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was removed in [5eb4361](https://github.com/NixOS/nixpkgs/commit/5eb43616fece393fd7cf80cbbd20b1ce41dae9b6), because we don't support the python2 package set any longer. We're not going to restart adding packages there.

Ah! I didn't think to look for a removal.

I'm working up to adding [gmvault](http://gmvault.org) as an application/service, but it's unfortunately pretty ancient and all based on Python 2. What would be the recommended way to include it? Should I include all of the necessary packages directly alongside the application package?

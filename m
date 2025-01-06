From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Mon, 06 Jan 2025 09:45:18 +0000
Message-ID: <371242.c2572742348@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2572742348
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but isn't x86_64-darwin dying out anyways? Does upstream run their tests on that platform, so that we may be able to steal potential fixes?
Asking because I'd be fine with ignoring tests on x86_64-darwin given that I don't know how worth it is to invest time into fixing issues associated with this platform. Not going to stop anybody, but if it were up to me, I'd pick the easy route here.

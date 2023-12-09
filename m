From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opt-in for running `installCheckPhase` on cross builds
Date: Sat, 09 Dec 2023 18:45:14 +0000
Message-ID: <273110.c1848611668@nixpkgs.nixlore.dev>
In-Reply-To: <273110@nixpkgs.nixlore.dev>
References: <273110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273110#issuecomment-1848611668
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO emulation is a fragile hack, and we should only be using it where it's absolutely necessary.  I don't think install checks rise to that bar.

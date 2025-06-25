From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Wed, 25 Jun 2025 22:50:10 +0000
Message-ID: <419838.c3006460422@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3006460422
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The thing is, that this firmware blobs target various hardware right? Not just what it is here about (AMD radeon). Could this harm other stuff?

Nobody knows. I guess that's kind of why unstable release channel exists.

I personally suggest pin to a tested, existing release until next release instead of bumping it everyday until AMD figures out what they are doing.

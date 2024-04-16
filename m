From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: 0.7.13 -> 0.8.0
Date: Tue, 16 Apr 2024 16:08:12 +0000
Message-ID: <302369.c2059450619@nixpkgs.nixlore.dev>
In-Reply-To: <302369@nixpkgs.nixlore.dev>
References: <302369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302369#issuecomment-2059450619
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this update might warrant a changelog note or some sort of evaluation warning, from the changelog:
> Important! Once you update to this release there are manually steps needed! You MUST perform a forced library scan on all libraries to migrate properly to the new foundation. Failure to do so may result in data loss.

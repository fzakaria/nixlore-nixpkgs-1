From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-02-19
Date: Sat, 22 Feb 2025 10:55:21 +0000
Message-ID: <383747.c2676146026@nixpkgs.nixlore.dev>
In-Reply-To: <383747@nixpkgs.nixlore.dev>
References: <383747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383747#issuecomment-2676146026
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update seems fine from my tests. There is a new release out, but I'm leaning more towards merging this first and testing that later.

That said, I've also been thinking that there doesn't seem to be any major issues with updating xanmod, so why don't we merge releases first and then test as we go? This will allow us to keep up with upstream better and reduce security risks from having outdated kernels. Other kernels in nixpkgs seem to follow a similar pattern: "If it builds, it's good to merge".

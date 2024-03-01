From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [Backport release-23.11] cuda-modules
Date: Fri, 01 Mar 2024 08:46:14 +0000
Message-ID: <272784.c1972762105@nixpkgs.nixlore.dev>
In-Reply-To: <272784@nixpkgs.nixlore.dev>
References: <272784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272784#issuecomment-1972762105
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @IlyaNiklyaev,

I think backporting new features and breaking interface changes is far from the optimal way to go here:
- it's two months until the next release;
- the PR had (as anticipated) caused a bit of fall out on the unstable which we've been slowly addressing, that it won't be clear what else to backport;
- cross-compilation support actually requires more work anyway (I think @ConnorBaker is iterating on that rn in https://github.com/ConnorBaker/cuda-modules).

I too would like to see a model more like rolling releases with merge trains, but right now it's easier to accept that "new features" take up to 6 months to "stabilize". Wdyt?

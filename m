From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: set rundir deterministically for reproducible builds
Date: Sun, 30 Mar 2025 17:34:01 +0000
Message-ID: <394335.c2764666839@nixpkgs.nixlore.dev>
In-Reply-To: <394335@nixpkgs.nixlore.dev>
References: <394335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394335#issuecomment-2764666839
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes sense! I guess you could only apply the patch when `stdenv.hostPlatform.isLinux`?

Yeah that's a better approach, Thanks @raboof. I'll update this
> I noticed on NixOS it seems `/var/run` is symlinked to `/run`... I wonder if we support any systems where `/var/run` does not exist?

I’m not sure about other systems too though but I doubt if there is

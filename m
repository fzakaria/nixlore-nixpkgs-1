From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 17:54:21 +0000
Message-ID: <323355.c2307551789@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2307551789
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3. Service is not enabled and started
> 
> 4. Service does not work correctly - it should modprobe 3 SPD modules (Does not happen). Should put a read of /proc/iomem and /proc/ioports into /tmp/ - they are empty - size=0.

I looked at the service and I'm not sure that's something I'd like to run on a multi-user system, without first learning more about the info it exposes. (I guess the files are only readable by root for a reason?)

Anyway, fixing (and enabling) the service happens at the NixOS level, not at the package level, so I don't think it's a blocker for packaging hardinfo2.

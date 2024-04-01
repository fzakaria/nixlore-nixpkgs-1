From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Mon, 01 Apr 2024 04:15:00 +0000
Message-ID: <300055.c2029128113@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2029128113
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm new to Nix/NixOS, but wouldn't this just install another version of xz, and not change the version used by other programs?
> 
> I wish there were a clear, official set of instructions on how to move your entire system to an older xz.

That's true. Didn't think about that.

My guess for why there isn't a simple way to downgrade is because the packages have to be rebuilt to depend on the older version.

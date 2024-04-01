From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Mon, 01 Apr 2024 13:35:22 +0000
Message-ID: <300055.c2029769790@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2029769790
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm new to Nix/NixOS, but wouldn't this just install another version of xz, and not change the version used by other programs?
> 
> I wish there were a clear, official set of instructions on how to move your entire system to an older xz.

You could manually down-version `xz` by using Nixpkgs overlays, but that means a mass rebuild.

> As you can see from the PR mentioned above where xz got downgraded it's over 5k rebuilds - so yeah that's not doable (and thing might break on the way) for the normal-user. 🙏🏻

It's doable on a laptop or desktop with enough CPU and RAM resource, but it takes a long time to build everything from source.

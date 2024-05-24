From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Fri, 24 May 2024 19:41:02 +0000
Message-ID: <303597.c2130247837@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2130247837
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I also don't understand why the machine is refusing x86_64-darwin tests. [hydra.nixos.org/build/261165283#tabs-buildsteps](https://hydra.nixos.org/build/261165283#tabs-buildsteps)
> 
> (We have no x86_64-darwin HW, it's all rosetta2.)

(Unrelated to this and now fixed; for some reason the "setup rosetta2 part of bootstrapping the machine" didn't run....)

From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Fri, 22 Nov 2024 18:40:05 +0000
Message-ID: <350069.c2494512547@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2494512547
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't seem to get wivrn to work. I can see the avahii daemon running, but I cannot find or see any of wivrn running. Games don't launch with it either, opencomposite says the openxr runtime isn't running.

I can reproduce, it's something to do with the avahi daemon. Running the daemon manually makes it work :p

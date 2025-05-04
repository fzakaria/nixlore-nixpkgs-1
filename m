From: "danielfz" <danielfz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Sun, 04 May 2025 15:54:19 +0000
Message-ID: <397129.c2849288225@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2849288225
X-GitHub-Login: danielfz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a nix "newbie" (1 year using it) and really wanted JDK 24 and managed to compile it, and had to do some of the same tricks. I had the same pandoc error, and it seems very thorny - in pandoc's issue tracker, they even mention that it could have to do with CPU architecture... It was a great learning experience for me, but in the end I should have checked here first :P

For reference, I also found this, but I don't think it's related: https://github.com/openjdk/jdk24u/commit/cbe8448f28895b887157c1f23a0cf70070449509
Another interesting detail is that they are very specific about the pandoc version required (some 2.*) and in nixpkgs we seem to get 3.*

(Now, this is a personal note, far from me to know what's best for nixpkgs, but if this was a project at work, I'd not add the pandoc dependency as it increases maintenance issues with little benefit - the benefit is only that you get documentation, which you can already get online)

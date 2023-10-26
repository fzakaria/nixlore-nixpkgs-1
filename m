From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Thu, 26 Oct 2023 19:49:52 +0000
Message-ID: <261266.c1781801038@nixpkgs.nixlore.dev>
In-Reply-To: <261266@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#issuecomment-1781801038
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does upstream advertise that as a feature?

only for using it in providers 

> For me this is a blocker, because I don't want that kind of application breakage within the package set, because it creates unresolvable constraints.

then this should probably be a policy thats written down in nixpkgs, because there is a few applications in the python package set which probably wouldn't need to be. 

Does it have to be it's own package set or is it fine for you if I just throw it into `pkgs/by-name`?
I'll try to do changes this weekend.

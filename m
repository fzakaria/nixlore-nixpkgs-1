From: "vaisriv" <vaisriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Wed, 25 Mar 2026 21:46:24 +0000
Message-ID: <418309.r4010088742@nixpkgs.nixlore.dev>
In-Reply-To: <418309@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#pullrequestreview-4010088742
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added pythonCheck testing
- disabled mpl tests due to rendering issues
- disabled xdoctest tests due to requiring network access

note that i am leaving the package on version 3.6.1 and not updating for now, as v3.7.0 and higher rely on [signalrcore](https://github.com/mandrewcito/signalrcore), which is not available on nixpkgs

(also rebased onto `nixpkgs/master` and ran `nix fmt`)

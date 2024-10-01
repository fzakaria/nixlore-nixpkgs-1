From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Tue, 01 Oct 2024 19:00:13 +0000
Message-ID: <342961.c2386743372@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2386743372
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I'm in the process of continously running `nixpkgs-review` as I believe some of the build failures on my end are simply due to hardware requirements. My reason for suspecting this is that all of the failures so far that I've seen are due to test cases failing, usually via a timeout.

Of course Nix plays a very large part in all of this.. for example the `ayatana-indicator-datetime` test failed because a directory it created via `mktemp` got wiped out of my `tmpfs /tmp` due to low memory..

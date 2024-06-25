From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Tue, 25 Jun 2024 21:13:14 +0000
Message-ID: <316975.c2189980003@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2189980003
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed up the application portion of the config so it can find the binary and will also properly concatenate the binary path and any flags/options into a string.
It has a check for a list so the user may provide just the package, or a list with a package and flags/options.

I tested it with wlx-overlay-s, which crashes and dumps upon launch in the systemd environment. Not sure why yet, but the application sandboxing is being addressed.

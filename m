From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-browser: init at 117.0.5938.157
Date: Tue, 07 Nov 2023 18:15:24 +0000
Message-ID: <261718.c1799386194@nixpkgs.nixlore.dev>
In-Reply-To: <261718@nixpkgs.nixlore.dev>
References: <261718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261718#issuecomment-1799386194
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably not relevant or blocking for the merge, but I had to rebase with `master` when testing this locally, so it got correctly built with `glibc 2.38` and not `2.37`. Also getting a bunch of `dbus` errors, but I assume that's from running it straight from `nixpkgs/results/bin`..

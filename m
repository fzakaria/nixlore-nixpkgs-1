From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap{,-splitter}: make deterministic add missing phase hook calls
Date: Sun, 10 Mar 2024 15:12:10 +0000
Message-ID: <294708.c1987264620@nixpkgs.nixlore.dev>
In-Reply-To: <294708@nixpkgs.nixlore.dev>
References: <294708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294708#issuecomment-1987264620
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, was this regression introduced in this PR or was it here before?

Not a regression, the same on master. Hydra is happy https://hydra.nixos.org/build/252879712, but local build fails on that test.

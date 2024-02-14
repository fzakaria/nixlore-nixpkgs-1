From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: fix src, wheel version
Date: Wed, 14 Feb 2024 00:19:44 +0000
Message-ID: <288404.c1942893171@nixpkgs.nixlore.dev>
In-Reply-To: <288404@nixpkgs.nixlore.dev>
References: <288404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288404#issuecomment-1942893171
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks. looking at hydra https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.qcodes.x86_64-linux/all there are more good builds than i expected to see. I don't think that disabling all the unit tests is the proper solution at this point. hydra shows the `test_step_ramp` failing once at the previous version.

I'll just merge this and create another PR to disable flaky the tests.

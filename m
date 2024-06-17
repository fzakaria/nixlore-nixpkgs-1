From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages, R: R 4.3.3 -> 4.4.1 and bump rPackages
Date: Mon, 17 Jun 2024 01:32:34 +0000
Message-ID: <315015.c2172008577@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015#issuecomment-2172008577
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure as to the best way forward: this bug really needs to be fixed upstream. Changing ABI/hardening/optimisation really does nothing, we just sidestep the bug during the test case with some luck. Is this any better than disabling tests?  rpy2 is also still broken with the old R 4.3.3 version as you've discovered, so there doesn't seem to be much point to holding the R version bump back waiting for a fix and we may as well pick one of these options and then update rpy2 when an upstream fix is available.

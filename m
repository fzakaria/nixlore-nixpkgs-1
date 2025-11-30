From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qmk on aarch64-darwin.
Date: Sun, 30 Nov 2025 12:21:33 +0000
Message-ID: <270986.c3592506072@nixpkgs.nixlore.dev>
In-Reply-To: <270986@nixpkgs.nixlore.dev>
References: <270986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270986#issuecomment-3592506072
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this issue be closed?  Since a5bc2142537dbffb161929d3f30e984fb2733478 (#357657) the `qmk` package uses `pkgsCross.avr.buildPackages.gcc` instead of explicitly specifying GCC 8.

From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Sun, 02 Mar 2025 21:26:00 +0000
Message-ID: <385908.c2692915717@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2692915717
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just finished the build and noticed that gdb is broken (mentioned issue in description) and that it includes the wrapper for it that I wrote in the past. Is this sourcing the build from one of "these" `gcc-arm-embeded` packages?
I'm sorry but I cannot find the source for the `pkgsCross.arm-embedded.buildPackages.gcc14`? I want to check it out and fix it (basically what I've done in this PR).

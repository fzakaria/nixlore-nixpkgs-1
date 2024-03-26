From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: 1.8.4 -> 1.8.5
Date: Tue, 26 Mar 2024 13:58:07 +0000
Message-ID: <299165.c2020502594@nixpkgs.nixlore.dev>
In-Reply-To: <299165@nixpkgs.nixlore.dev>
References: <299165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299165#issuecomment-2020502594
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for some reason many of the prereqs are not cached and thus need to be built. i started to build on my machine and can verify that many packages needed to get built before nbqa. had to kill the build because need my cycles for other things.

This weird though. How come the `nixpkgs-review` succeeds then ?
Also, this release only takes care of fixing a test. I really doubt that it introduces a regression.

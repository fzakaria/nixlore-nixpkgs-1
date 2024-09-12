From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Thu, 12 Sep 2024 11:01:22 +0000
Message-ID: <337781.r2299852413@nixpkgs.nixlore.dev>
In-Reply-To: <337781@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#pullrequestreview-2299852413
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your great efforts @supinie. I've tested the package for a bit and everything seems to be working well. I just have a few suggestions which I hope you can address.

**Note:** I think we should create a wrapper derivation for servo in the future so that we don't have to always re-compile it when the build doesn't change, for example if we only modify the runtime deps or env vars.

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Tue, 08 Oct 2024 23:26:41 +0000
Message-ID: <334243.c2400984078@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2400984078
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be good for us to make a stub `darwin.sw_vers` package that just prints out `$MACOSX_DEPLOYMENT_TARGET` for situations like this, if you wanted to generalize the work a bit for future packagers.

I suggested something like that in https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2308608633. According to https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2308610833, this package actually needs the whole output. The fake `sw_vers` should probably get the info out of the SDK and print it back.

From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jankyborders: init at 1.6.0
Date: Mon, 20 Nov 2023 20:10:24 +0000
Message-ID: <268334.c1819729149@nixpkgs.nixlore.dev>
In-Reply-To: <268334@nixpkgs.nixlore.dev>
References: <268334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268334#issuecomment-1819729149
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not used nix before, but this error might be due to linking with an outdated version of SkyLight. The missing symbol was added in Ventura I think.

This would make sense... unfortunately the sdk version we're utilizing in nixpkgs looks like just [11.0](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk-11.0/private-frameworks.nix#L17). So this might be dependent on https://github.com/NixOS/nixpkgs/pull/229210 ?

From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: remove openvdb override
Date: Wed, 06 Nov 2024 17:44:06 +0000
Message-ID: <354038.c2460406390@nixpkgs.nixlore.dev>
In-Reply-To: <354038@nixpkgs.nixlore.dev>
References: <354038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354038#issuecomment-2460406390
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well a 48G limit on the daemon didn't help, it's still ramping up to 51G

I'm now running with 20/32 cores which should help

Edit: I think because it was building both orca-slicer and bambu-studio at the same time it was still going nuts. Now on `--cores 6` which looks a lot better

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.zigpy: 0.58.1 -> 0.59.0
Date: Fri, 10 Nov 2023 15:41:34 +0000
Message-ID: <265610.c1805962120@nixpkgs.nixlore.dev>
In-Reply-To: <265610@nixpkgs.nixlore.dev>
References: <265610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265610#issuecomment-1805962120
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks the zigpy-xbee and zigpz-znp tests. I reported the issue to both projects, zigpy-xbee has a fix on master, no reaction on zigpy-znp. Neither made a release yet.

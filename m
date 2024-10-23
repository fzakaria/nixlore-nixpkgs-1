From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: add service
Date: Wed, 23 Oct 2024 14:28:49 +0000
Message-ID: <318188.c2432411034@nixpkgs.nixlore.dev>
In-Reply-To: <318188@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188#issuecomment-2432411034
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It seems to be related to libxml2 having disabled HTTP support by default.

This will be resolved soon I hope, with https://github.com/NixOS/nixpkgs/pull/350694. Maybe you can try to rebase this PR on that and see if it fixes it?

Apart from that the code looks good, but I didn't test and I'm not a geoserver user, so I'd prefer someone with more exp than me to approve.

> This PR stems from June.

Once, it took me a year and a half to get a PR merged (not on nixpkgs though), you still have a long way to go before beating this 😜

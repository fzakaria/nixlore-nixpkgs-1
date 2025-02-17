From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Mon, 17 Feb 2025 07:21:52 +0000
Message-ID: <382282.c2662256737@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2662256737
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the security fix introduced a regression.

Yes, we've been discussing this upthread a little bit and also in #382032.

The idea was to apply the patch to fix the regression, but at this stage we might just as well wait for the new release. While technically the release is made on Thursday, it should be "stamped" (tagged in git) later today already. So by tomorrow morning the latest we should be able to update to 17.4 etc. and be done with it afterwards.

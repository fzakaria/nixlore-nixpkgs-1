From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.networkmanager-qt: backport patch to fix NM 1.44 incompatibility
Date: Fri, 03 Nov 2023 00:23:53 +0000
Message-ID: <265055.c1791737305@nixpkgs.nixlore.dev>
In-Reply-To: <265055@nixpkgs.nixlore.dev>
References: <265055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265055#issuecomment-1791737305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this locally. I removed the revert to 1.42.8 on my fork and WiFis are now displayed after a NetworkManager restart but wifi passwords provieded via kwallet don't work and the applet reports back that no secrets where provided or that no agents were available for this request. 

So this PR only partially fixes the problem.

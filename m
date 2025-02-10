From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPEs in package metadata for better vulnerability tracking
Date: Mon, 10 Feb 2025 16:32:53 +0000
Message-ID: <354012.c2648604034@nixpkgs.nixlore.dev>
In-Reply-To: <354012@nixpkgs.nixlore.dev>
References: <354012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2648604034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have a consensus here that we want to use the proposed tracking-information style? How about we do a PR with that idea to see it in reality? 

----

> purl = "pkg:pypi/openstackclient";

We could add a passhtru to fetchpypi (maybe purl or so?) to automatically add this information?

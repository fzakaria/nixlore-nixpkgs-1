From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] cups: fix socket-only usage after CVE-2024-35235
Date: Wed, 28 Aug 2024 13:00:40 +0000
Message-ID: <337748.c2315256153@nixpkgs.nixlore.dev>
In-Reply-To: <337748@nixpkgs.nixlore.dev>
References: <337748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337748#issuecomment-2315256153
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @risicle, for your fast reaction!

> ~Sounds like this would have been caught if the `cups-pdf` test were in cups' `passthru.tests`. Suggest adding it here (and of course on master)~ oh, fully read comment - but it's still probably worth adding it to `passthru.tests`

How about this: We add `cups-pdf` to the `passthru.tests` of `cups`, and we expand the `printing-*` vm tests such that they also cover the case of `listenAddresses = []`.  If you approve I can prepare a pull request for the master branch immediately.

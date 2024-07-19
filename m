From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools, thrift: Fix setuptools to give thrift python 3.12 support
Date: Fri, 19 Jul 2024 11:58:32 +0000
Message-ID: <328415.c2238986845@nixpkgs.nixlore.dev>
In-Reply-To: <328415@nixpkgs.nixlore.dev>
References: <328415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328415#issuecomment-2238986845
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer having to make the dependency on distutils explicit.

He he ... see we comments on each other PR ;-)

I can understand you point.But think it is better to make `setuptools` behave as expected. To avoid confusions/problems for people packaging. 

If you need to add `distutils` dependency explicit. How shall people know this? In python world `distutils` is gone and the way to get backward compatibility is by installing `setuptools`. Then people need specific knowledge that in nixpkgs we add distutils explicit.

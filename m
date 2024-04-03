From: "ejiek" <ejiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pulumi-resource-aws v6.28.1 (unstable)
Date: Wed, 03 Apr 2024 19:48:25 +0000
Message-ID: <300994.c2035448566@nixpkgs.nixlore.dev>
In-Reply-To: <300994@nixpkgs.nixlore.dev>
References: <300994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300994#issuecomment-2035448566
X-GitHub-Login: ejiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have our answers 🥳

PyPI outage caused pulumi team to run CI twice. This situation is an exception so I suggest we just leave it be for the `v6.28.1`.

[Our pulumi issue](https://github.com/pulumi/ci-mgmt/issues/874) was moved from pulumi-aws repo to the [CI managment one](https://github.com/pulumi/ci-mgmt) to deal with the fact that pulumi pipelines might generate files inconsistancy in some rare cases.

I suggest closing this one unless we want to ask pulumi team to clean the `v6.28.1` release.

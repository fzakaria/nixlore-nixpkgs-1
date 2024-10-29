From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Tue, 29 Oct 2024 21:09:20 +0000
Message-ID: <351767.c2445335575@nixpkgs.nixlore.dev>
In-Reply-To: <351767@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#issuecomment-2445335575
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `npm error request to https://registry.npmjs.org/yocto-queue failed: cache mode is 'only-if-cached' but no cached response is available.`
> 
> The yocto-queue entry in [upstream's package-lock.json](https://github.com/jfmengels/node-elm-review/blob/v2.12.0/package-lock.json#L6812) is missing values for `resolved` and `integrity`. Upstream needs to regenerate their lock file.

Is there a workaround if they don't do it?

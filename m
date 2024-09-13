From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Fri, 13 Sep 2024 11:21:38 +0000
Message-ID: <327982.c2348697642@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2348697642
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zen doesn't use the same build system as Firefox, it uses a wrapper on top of it(? as I understand) called [surfer](https://github.com/zen-browser/surfer).
> 
> AFAIK `buildMozillaMach` won't work without re-implementing surfer or patching it heavily

But even then you don't need surfer for all of this as it basicly a cli to download firefox to certain paths and build it. with patches, so can't this be implemented without surfer?

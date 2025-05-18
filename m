From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird-lg: disable frontend checks on darwin
Date: Sun, 18 May 2025 13:53:39 +0000
Message-ID: <408384.c2889004672@nixpkgs.nixlore.dev>
In-Reply-To: <408384@nixpkgs.nixlore.dev>
References: <408384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408384#issuecomment-2889004672
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's a good idea to skip all tests just because of one.
> 
> At the time, I reported the issue to the bird-lg maintainer and he was reactive to adapt the code to meet nix requirements [xddxdd/bird-lg-go#46](https://github.com/xddxdd/bird-lg-go/issues/46)
> 
> I would suggest having the same approach here

can you apply that? was just looking to make it building for ZHF so that it does not get marked broken on darwin.

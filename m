From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Thu, 27 Mar 2025 10:54:02 +0000
Message-ID: <393122.c2757594689@nixpkgs.nixlore.dev>
In-Reply-To: <393122@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122#issuecomment-2757594689
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but we should notice that it breaks when building the dependent tree right in pr review?
> 
> 
> 
> That would be best. However a normal nixpkgs-review will only rebuild python312 and python313, so it's much better to fix issues in a version-indepent way (i.e. postPatch / patches / ...).

gotcha

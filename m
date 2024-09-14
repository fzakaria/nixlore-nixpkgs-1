From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ml-dtypes: 0.4.0 -> 0.5.0
Date: Sat, 14 Sep 2024 13:42:50 +0000
Message-ID: <341642.c2350996333@nixpkgs.nixlore.dev>
In-Reply-To: <341642@nixpkgs.nixlore.dev>
References: <341642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341642#issuecomment-2350996333
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Don't we need to add `pythonRelaxDepsHook` for `pythonRelaxDeps` to work?
> 
> No, we don't need it anymore (this has changed a few weeks, months ? ago).

Ah I see, changed in https://github.com/NixOS/nixpkgs/commit/3bfb20e63832e703bb7a380e761e9b9438a303d7

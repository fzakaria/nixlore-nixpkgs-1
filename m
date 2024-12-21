From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {itk_5_2, python312Packages.itk}: unbreak by disabling RTK cmake module
Date: Sat, 21 Dec 2024 03:40:28 +0000
Message-ID: <366994.c2557978493@nixpkgs.nixlore.dev>
In-Reply-To: <366994@nixpkgs.nixlore.dev>
References: <366994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366994#issuecomment-2557978493
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it makes sense to hide building rtk(and future modules) behind a function option that is off by default

I think what's done here is fine. There's not much sense having Nix wrappers for a bunch of modules that aren't build by default since they'll likely bitrot.

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sip: 6.8.0 -> 6.8.1
Date: Wed, 24 Jan 2024 01:59:37 +0000
Message-ID: <281180.c1907223905@nixpkgs.nixlore.dev>
In-Reply-To: <281180@nixpkgs.nixlore.dev>
References: <281180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281180#issuecomment-1907223905
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does aarch64-darwin fail with
> 
> > error: attribute 'tests' in selection path 'python311Packages.sip.passthru.tests' not found
> 
> ?

see if pythonPackages.poppler-qt5 builds on aarch64-darwin even with this change, maybe try ofborg ?

From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Wed, 04 Sep 2024 22:06:20 +0000
Message-ID: <339614.c2330236360@nixpkgs.nixlore.dev>
In-Reply-To: <339614@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#issuecomment-2330236360
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy with the general approach here as discussed on Matrix, but I’m −1 on introducing 3.1 as yet another version, when we’ll already have 3.0, 3.2, and 3.3. Ideally we’d only have one version of OpenSSL; Arch, Alpine, and Void ship 3.3 and 1.1, and Fedora ships only 3.2.
> 
> I think that we should rename `openssl_3` to `openssl_3_0` if it’s no longer going to be the default, though that might be unnecessary churn if we can hopefully remove it after the 24.11 release.

Fair, reduce to 3_3, 3_0, 1_1 for 24.11?

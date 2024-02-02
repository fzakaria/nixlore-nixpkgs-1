From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Fri, 02 Feb 2024 02:46:31 +0000
Message-ID: <285657.c1922693321@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#issuecomment-1922693321
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't use by-name, because we need libsForQt5.callPackage.

I think it still fits into `by-name`, if you `callPackage` the path of the package in `by-name`. There's a lot of new packages that do this to inherit from `darwin.apple_sdk.frameworks` for example.

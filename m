From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when using `swiftc` to build a derivation
Date: Thu, 07 Nov 2024 08:51:06 +0000
Message-ID: <354160.c2461654375@nixpkgs.nixlore.dev>
In-Reply-To: <354160@nixpkgs.nixlore.dev>
References: <354160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354160#issuecomment-2461654375
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does apple-sdk_14 work?

Just tried it and it does not work. The error is different however, with v14 the compiler complains that it could not build the module `LocalAuthentication`.

Thanks again for your assistance, using the default SDK without the patch seems to work fine for now, so I'll go ahead and close the issue 😄

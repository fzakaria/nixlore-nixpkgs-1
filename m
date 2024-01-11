From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `backblaze-b2`'s executable to `b2`
Date: Thu, 11 Jan 2024 14:39:28 +0000
Message-ID: <278098.c1887326016@nixpkgs.nixlore.dev>
In-Reply-To: <278098@nixpkgs.nixlore.dev>
References: <278098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278098#issuecomment-1887326016
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also fine with the configuration option. Generally I think it is best to not do modifications like renaming of binaries etc and keeping it as vanilla as possible. In this case however, besides being compatible with other distros, we most importantly must be backwards compatible to older nixpkgs versions. Renaming it by default will definitely break things. So keeping it as is and optionally naming it `b2` controlled via an argument as suggested seems to be the best solution to me.

I don’t think there is something like aliasExecutable.

@teto would you like to create a PR for this change?

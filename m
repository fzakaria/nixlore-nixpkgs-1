From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: codium
Date: Wed, 23 Oct 2024 17:29:10 +0000
Message-ID: <316833.c2432948665@nixpkgs.nixlore.dev>
In-Reply-To: <316833@nixpkgs.nixlore.dev>
References: <316833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316833#issuecomment-2432948665
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest that codium should be its own separate package, but should be an `overrideAttrs` of vscodium.

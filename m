From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Tue, 25 Mar 2025 10:02:58 +0000
Message-ID: <379291.c2750725755@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2750725755
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lblasc I just tried by using `nixpkgs/master` but I'm still getting the `module 'OpenSSL.crypto' has no attribute 'sign'`. Can you provide the specific nixpkgs commit you used? In my case it's `a097cc53a871584bc35c332f61eb8cf3885ff90c`

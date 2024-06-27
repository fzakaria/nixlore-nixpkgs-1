From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Thu, 27 Jun 2024 11:06:22 +0000
Message-ID: <322625.c2194399412@nixpkgs.nixlore.dev>
In-Reply-To: <322625@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#issuecomment-2194399412
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eval is failing, there is no `src.rev` in the new derivation, additionally new packages should be in `pkgs/by-name`

Yes, already noticed it and addressed it, but this is a python library and shouldn't be in `pkgs/by-name`

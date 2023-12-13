From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.19.4 -> 0.20.2, python311Packages.transformers: 4.36.1 -> 4.36.2
Date: Wed, 13 Dec 2023 01:55:17 +0000
Message-ID: <273538.c1853145254@nixpkgs.nixlore.dev>
In-Reply-To: <273538@nixpkgs.nixlore.dev>
References: <273538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273538#issuecomment-1853145254
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ctranslate2 seems to be updated to latest and this seems to cause breakage.
I'm not sure how old the transformers update is, but maybe we just need to wait until other packages have caught up.

I don't think there is anything I can do to move this forward, we have to wait at least a week for individual package maintainers to come forward and diagnose the failure.

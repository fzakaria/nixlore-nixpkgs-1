From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyasynchat: fix tests
Date: Mon, 03 Feb 2025 11:23:54 +0000
Message-ID: <378792.c2630671559@nixpkgs.nixlore.dev>
In-Reply-To: <378792@nixpkgs.nixlore.dev>
References: <378792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378792#issuecomment-2630671559
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, in that case this can just go into `staging`. Python 3.10 support is not that important.

(And I think it would need to use optionalAttrs, `null` is different from unset if I remember correctly.)

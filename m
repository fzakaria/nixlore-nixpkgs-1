From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse gets killed whenever something tries to use it
Date: Mon, 12 Aug 2024 14:12:07 +0000
Message-ID: <334140.c2284099346@nixpkgs.nixlore.dev>
In-Reply-To: <334140@nixpkgs.nixlore.dev>
References: <334140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334140#issuecomment-2284099346
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/diniamo/niqs - The bug happens on the `thinkpad` host (which I should rename because as it turns out, it's not a actually a thinkpad).

Relevant parts (?):
- https://github.com/diniamo/niqs/blob/c88a0ff8bc8a0dec687b37e219498cff36be3121/modules/workstation/services.nix#L34-L40
- https://github.com/diniamo/niqs/blob/c88a0ff8bc8a0dec687b37e219498cff36be3121/modules/shared/boot.nix#L40

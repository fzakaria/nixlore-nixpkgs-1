From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.8 -> 2.14.3
Date: Wed, 24 Sep 2025 14:10:28 +0000
Message-ID: <396195.c3328704939@nixpkgs.nixlore.dev>
In-Reply-To: <396195@nixpkgs.nixlore.dev>
References: <396195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-3328704939
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we might be able to build libxml2 with `--with-legacy` to significantly reduce the ABI breakage. We could consider doing that in `libxml2` itself and adding the symlink hack. Or we could introduce a new "legacy" package that does it to protect most users from the edge cases.

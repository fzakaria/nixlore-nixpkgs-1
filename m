From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.minio-hs: Use crypton-connection instead of unmaintained connection
Date: Tue, 19 Mar 2024 09:09:40 +0000
Message-ID: <297120.c2006423876@nixpkgs.nixlore.dev>
In-Reply-To: <297120@nixpkgs.nixlore.dev>
References: <297120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297120#issuecomment-2006423876
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is still marked transitively broken because of `connection`. Could you run `./maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh` to unmark it as broken?

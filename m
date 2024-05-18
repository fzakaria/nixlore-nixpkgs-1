From: "guiguid" <guiguid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlpage : 0.15.1 -> 0.20.0
Date: Sat, 18 May 2024 14:38:14 +0000
Message-ID: <298107.c2118844096@nixpkgs.nixlore.dev>
In-Reply-To: <298107@nixpkgs.nixlore.dev>
References: <298107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298107#issuecomment-2118844096
X-GitHub-Login: guiguid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want going for 2 others months for review.
Reviewers are very busy, and sqlpage updates are faster than review ;-) .
Please vote this PR if you like Sqlpage.

When waiting for merge, you can do : 
```nix
git clone --depth 2 https://github.com/guiguid/nixpkgs.git ./mynixpkgs
git checkout sqlpage-latest
export NIXPKGS=/home/yourname/path/to/mynixpkgs
nix-build -I nixpkgs=$NIXPKGS -A sqlpage
# to run
/nix/store/aaabbbbbddddd4444rrreeee-sqlpage-0.2x.x/bin/sqlpage
# or
./result/bin/sqlpage
```

Edit : update to 0.21.0 : https://github.com/NixOS/nixpkgs/commit/0744770089fa5a0f57bb528fd3be2fb8544b32c1

From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix `regenerate-hackage-packages.sh`, and `Cabal_3_12_1_0`
Date: Fri, 19 Jul 2024 05:30:20 +0000
Message-ID: <327556.c2238230233@nixpkgs.nixlore.dev>
In-Reply-To: <327556@nixpkgs.nixlore.dev>
References: <327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327556#issuecomment-2238230233
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this line of the `ofborg-eval` output https://gist.github.com/GrahamcOfBorg/2f560c707f1b1eb8bdbf618129f362ef#file-output-path-comparison-L145-L147 it refers to `crypton-connection_0_4_0`.

However, `..._0_4_0` is nowhere in my branch; it's correctly updated to `..._0_4_1`. Is this error referring to a different repository?

From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.haskell-language-server: Correct dependency versions
Date: Wed, 28 Feb 2024 00:00:44 +0000
Message-ID: <290606.c1967936083@nixpkgs.nixlore.dev>
In-Reply-To: <290606@nixpkgs.nixlore.dev>
References: <290606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290606#issuecomment-1967936083
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fyi, in case you are curious and don’t yet know. The reason lsp is not pinned to the current stackage version is because I opted out of that default:

https://github.com/NixOS/nixpkgs/blob/5d1b96ebf291b4d0695613d914914d163e99638d/maintainers/scripts/haskell/update-stackage.sh#L66

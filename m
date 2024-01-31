From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: update `http-io-streams`
Date: Wed, 31 Jan 2024 18:37:04 +0000
Message-ID: <284439.c1919707900@nixpkgs.nixlore.dev>
In-Reply-To: <284439@nixpkgs.nixlore.dev>
References: <284439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284439#issuecomment-1919707900
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with this PR is, that it is manually editing our stackage pin file. I guess the best solution for this is, that we do another stackage bump on haskell-updates, assuming there is an LTS release containing that minor version bump.

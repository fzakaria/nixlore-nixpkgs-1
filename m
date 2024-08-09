From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: unbreak bytezap
Date: Fri, 09 Aug 2024 06:54:56 +0000
Message-ID: <333364.c2277268174@nixpkgs.nixlore.dev>
In-Reply-To: <333364@nixpkgs.nixlore.dev>
References: <333364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333364#issuecomment-2277268174
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After modifying `broken.yaml` you can run `maintainers/scripts/haskell/regenerate-hackage-packages.sh`, and then your package will be actually unbroken.

Most days this will work, however eval can get broken occasionally, depending on the updates which come from Hackage. (See #333379 for example).

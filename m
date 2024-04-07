From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.zip: Don't check
Date: Sun, 07 Apr 2024 10:22:37 +0000
Message-ID: <302306.c2041408603@nixpkgs.nixlore.dev>
In-Reply-To: <302306@nixpkgs.nixlore.dev>
References: <302306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302306#issuecomment-2041408603
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems okay, as the archives seem to be randomly generated in the test suite (can you try to confirm?). Override needs to be exclusive to darwin, so `configuration-darwin.nix`.

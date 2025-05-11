From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc912.{feed,xml-conduit}: fix
Date: Sun, 11 May 2025 09:16:51 +0000
Message-ID: <406003.c2869648278@nixpkgs.nixlore.dev>
In-Reply-To: <406003@nixpkgs.nixlore.dev>
References: <406003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406003#issuecomment-2869648278
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xml-conduit has a reverse dependency closure of 3759, so that's probably why. Maybe better to wait on the next rotation for this or merge into staging…

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] workflows/periodic-merge: set custom name for haskell-updates merge
Date: Sat, 17 May 2025 18:10:48 +0000
Message-ID: <408072.c2888520523@nixpkgs.nixlore.dev>
In-Reply-To: <408072@nixpkgs.nixlore.dev>
References: <408072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408072#issuecomment-2888520523
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not going to bother with backporting the "periodic merge" related changes to 24.11 - those scheduled workflows are run from master anyway and it's unlikely that we will hit conflicts for other backports for the remainder of 24.11.

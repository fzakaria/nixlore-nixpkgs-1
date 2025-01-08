From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] workflows: small refactors
Date: Wed, 08 Jan 2025 20:20:59 +0000
Message-ID: <371216.c2578580480@nixpkgs.nixlore.dev>
In-Reply-To: <371216@nixpkgs.nixlore.dev>
References: <371216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371216#issuecomment-2578580480
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added two more commits, one to rename some `baseSha` to `targetSha` - because we use two conflicting definitions of what the "base commit" is, right now. The other commit is a README for the workflows folder, introducing some concepts used in many of the workflows and a common terminology. The contents of that README are the result of trying to understand why all the different pieces are in place as they are right now.

I would appreciate a thorough review of that README (@infinisil, @Mic92), both to improve its quality, but also to enhance / confirm my own understanding.

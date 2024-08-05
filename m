From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Mon, 05 Aug 2024 09:14:34 +0000
Message-ID: <330316.c2268571052@nixpkgs.nixlore.dev>
In-Reply-To: <330316@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#issuecomment-2268571052
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add me as a reviewer on PRs like this in future? I keep not finding out about them until after they've already been merged, despite being an LLVM maintainer.

I'm not convinced this is a good idea — compiler authors turn things into errors for a reason, and as a distribution we have our part to play in getting problematic things fixed.  It's fine to disable the errors for packages where it's not reasonably possible to get them fixed, but doing it globally means even packages that would be simple to fix properly don't get fixed.

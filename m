From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish
Date: Thu, 13 Mar 2025 15:25:39 +0000
Message-ID: <389377.c2721657598@nixpkgs.nixlore.dev>
In-Reply-To: <389377@nixpkgs.nixlore.dev>
References: <389377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389377#issuecomment-2721657598
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens Thanks for re-running the hydra build!

Totally understand that binfmt is unsuitable for testing. It was more so to reason why I couldn't just get on with building fish myself and why I was relying on the cached drv existing, precisely because binfmt is unreliable especially when fish already has flaky tests.

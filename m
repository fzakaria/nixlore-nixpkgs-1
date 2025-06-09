From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fyne: deprecated repo
Date: Mon, 09 Jun 2025 19:17:25 +0000
Message-ID: <414881.c2956738395@nixpkgs.nixlore.dev>
In-Reply-To: <414881@nixpkgs.nixlore.dev>
References: <414881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414881#issuecomment-2956738395
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up!

So far, that repository does not have any releases. I'm not sure it's wise for us to package it up yet until they have a release put together. I've set myself to get alerts from there, like I get from the core Fyne repository.

If your system is flake compatible, you can try running from my pre-release branch with something like `nix run "github:greg-hellings/nixpkgs/fyne-tools-update#fyne"`. That's the tip of the branch as of right now. On my system it compiles and runs just "fyne" 😆. Let me know if it works for you, so I know if I'm on the right track for when they make a release on that repository.

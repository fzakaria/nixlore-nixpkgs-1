From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sat, 21 Dec 2024 15:54:59 +0000
Message-ID: <355847.c2558158353@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2558158353
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not very related to ofborg itself but now we have a nixpkgs-review bot based on GitHub Actions from Brazil :brazil:.

I trigger builds using a Telegram bot command and it notifies me back when all builds are done, and, of course nixpkgs-review post the comments on PRs.

A feature that we would like is some way to add a text into the comment so we could link to the workflow logs there.

This is the repo: https://github.com/nixosbrasil/nixpkgs-reviewd

If @lucasewd comments on any PR there it is because of this.

From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: error="unauthenticated: unregistered runner" unless .runner is deleted
Date: Sat, 21 Feb 2026 21:35:05 +0000
Message-ID: <408019.c3939543128@nixpkgs.nixlore.dev>
In-Reply-To: <408019@nixpkgs.nixlore.dev>
References: <408019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408019#issuecomment-3939543128
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to your code snippet, I now know that I can setup a `forgejo-runner` by overriding the package for `gitea-actions-runner`. Hope you don't mind me yoinking that!

Would be great to have a separate `forgejo-runner` option (but that's for a separate issue and possible an almost duplicate of the `gitea-actions-runner`) and the file regenerated when rebuilding as per this issue.

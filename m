From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.05] github-runner: 2.317.0 -> 2.319.1
Date: Tue, 20 Aug 2024 16:33:25 +0000
Message-ID: <333767.c2299281444@nixpkgs.nixlore.dev>
In-Reply-To: <333767@nixpkgs.nixlore.dev>
References: <333767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333767#issuecomment-2299281444
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it's annoying this was changed. This means backports will never be working automatically from now on. Can we move unstable back to using `sha256`?  I'm a bit worried as Github Actions runners will just blackout after a while if they're not updated soon enough.   If we have to manually update the patches for every backport that is really frustrating

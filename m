From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use linuxPackages.nvidiaPackages.production due to misspelling "ssha256"
Date: Wed, 18 Dec 2024 23:14:42 +0000
Message-ID: <366350.c2552444663@nixpkgs.nixlore.dev>
In-Reply-To: <366350@nixpkgs.nixlore.dev>
References: <366350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366350#issuecomment-2552444663
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can temporarily use the `mkDriver` helper with the corrected hashes, until the fix reaches unstable.

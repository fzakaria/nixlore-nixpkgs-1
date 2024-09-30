From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards unified image builders
Date: Mon, 30 Sep 2024 17:18:52 +0000
Message-ID: <324817.c2383757435@nixpkgs.nixlore.dev>
In-Reply-To: <324817@nixpkgs.nixlore.dev>
References: <324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324817#issuecomment-2383757435
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On my second point, just brainstorming here, but could we use systemd-repart/repart/something based on them to add partitions to an image file with a pre-existing GPT? I can see that adding partitions is supported in systemd-repart, at least, but this looks like it could get complicated.

Yes this was the primary purpose it was developed for in the first place!  If you pass it an image with `--image` that already has a GPT; it will just do purely additive operations. We could perhaps add an option to add a base image to the module?

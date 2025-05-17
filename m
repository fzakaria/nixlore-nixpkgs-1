From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Sat, 17 May 2025 19:08:09 +0000
Message-ID: <353059.c2888542277@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2888542277
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for all the work! Could you clarify to me which would be the "next release"? Are you refering to the nixpkgs nixos-25.05? How can I keep an eye on? When this issue is closed and a PR updating docker with the fixed moby is merged here?

Oh, I'm sorry for the confusion! I meant the next Docker release. When it's tagged I'll try to bump the version on nixpkgs as soon as possible; there's not a Docker release yet.

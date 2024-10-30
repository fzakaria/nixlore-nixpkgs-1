From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opentelemetry-proto
Date: Wed, 30 Oct 2024 04:54:42 +0000
Message-ID: <349361.c2445845809@nixpkgs.nixlore.dev>
In-Reply-To: <349361@nixpkgs.nixlore.dev>
References: <349361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349361#issuecomment-2445845809
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devzero, if you need to something running sooner, you could copy the affected packages from `staging` and use them as overlays. Here are [changes on my local machine](https://github.com/womfoo/dotfiles/blob/7dd7d403a6fff68270f35167d7a50ff74b56a4e3/nix/homelab/overlays/overlay-x86_64.nix#L4-L9) to get `open-webui` running on unstable.

From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 0ad Failed to launch, segmentation fault.
Date: Sun, 23 Mar 2025 14:58:59 +0000
Message-ID: <392289.c2746258793@nixpkgs.nixlore.dev>
In-Reply-To: <392289@nixpkgs.nixlore.dev>
References: <392289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392289#issuecomment-2746258793
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only zeroad-unwrapped is built by hydra, because `zeroad-data` is too large. I presume that's also why it doesn't show up on search.nixos.org?

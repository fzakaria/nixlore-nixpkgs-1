From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-enter not working from x86_64 nixos host to aarch64 nixos target
Date: Tue, 08 Oct 2024 21:46:07 +0000
Message-ID: <346504.c2400878608@nixpkgs.nixlore.dev>
In-Reply-To: <346504@nixpkgs.nixlore.dev>
References: <346504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346504#issuecomment-2400878608
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `boot.binfmt.preferStaticEmulators = true;` nixos-enter seems to work well. If memory serves it usually sets the hostname and does a few things that aren't happening, but maybe I'm misremembering. I'm very grateful just to be able to get into the system! Many thanks to @jcaesar for the work, @SuperSandro2000 for the reviews on the PR, and @atemu for alerting me!

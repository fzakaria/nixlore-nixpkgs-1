From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man: System manpages have higher priority than user manpages
Date: Thu, 17 Oct 2024 15:46:08 +0000
Message-ID: <348946.c2419905151@nixpkgs.nixlore.dev>
In-Reply-To: <348946@nixpkgs.nixlore.dev>
References: <348946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348946#issuecomment-2419905151
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `PATH` has been preferred so far since it also works correctly-ish with `nix-shell`, see https://github.com/NixOS/nix/pull/4702.

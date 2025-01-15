From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-player: init at unstable-2025-01-14
Date: Wed, 15 Jan 2025 15:05:43 +0000
Message-ID: <373897.c2593107886@nixpkgs.nixlore.dev>
In-Reply-To: <373897@nixpkgs.nixlore.dev>
References: <373897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373897#issuecomment-2593107886
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that is what I wanted. It builds fine. But I can't get it to run.

The force-linking libwayland-client that upstream nixos-cosmic does for all libcosmic-based apps is load-bearing and would be needed here too for it to run (it appears to have been excluded when copy-pasting)

> I still want to get Lily's blessing to use her work and make her I credit her before merging this though.

I unfortunately will not be blessing this work, but I also won't stop you from following license terms if you copy-paste substantial portions, and I don't otherwise mind the work! (most relevantly source attribution is required for substantially copy-pasted portions -- a courtesy link in code comment to nixos-cosmic so people know where to update the derivation from when it needs updating would be helpful too, but is not strictly required)

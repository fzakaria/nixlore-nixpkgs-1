From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 06 Jul 2025 18:06:46 +0000
Message-ID: <420888.c3042316570@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3042316570
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, I don't mind waiting and seeing and this effort has been a learning experience for me as well.

On removing utilities: I still don't understand the benefit of including them (the python wrappers in `$out/bin/`) or having an option for them. Just because we can use Nix features to package them (when it'd be harder for fedora) doesn't mean that we should without a good use case for NixOS users specifically. 

On the benefit of m1n1 (and similar) in nixpkgs: we get auto-updates, CI/caching, more visibility to the project and being able to more easily keep up with the changes in nixpkgs when they occur. I'd also suggest that it would be beneficial to the effort of stable releases since it lowers the downstream packaging burden that nixos-apple-silicon will have to do on its own. We could very well end up in a situation where we just have to maintain the downstream kernel, install documentation, and the bootstrap-installer we know those components cannot be upstreamed into nixpkgs.

We already have many asahi-specific packages upstream (asahi-audio, asahi-bless and co., bankstown-lv2, etc).

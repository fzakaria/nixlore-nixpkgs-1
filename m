From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 14:59:51 +0000
Message-ID: <264717.c1789109715@nixpkgs.nixlore.dev>
In-Reply-To: <264717@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#issuecomment-1789109715
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A better approach than this would be packaging [picolove](https://github.com/picolove/picolove) and making this simply run the celeste-classic cartridge via picolove (this would keep unfree lua code but remove unfree native code). But it's completely up to you, and I'm approving this since it works fine.

Yeah, I think this would be nice, but the repo looks unmaintained and its not packaged for nix yet. I'll try to make some wrapper function (`mkPico8`?), but I'm not sure how and what name I should use.

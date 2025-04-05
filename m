From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sat, 05 Apr 2025 04:33:46 +0000
Message-ID: <395817.c2780204976@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2780204976
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So why do we not want to wrap cosmic-comp with Xwayland, requiring Xwayland to be globally, but we do want to wrap COSMIC apps with the icon paths rather than requiring them to be globally installed? Shouldn't we at least be consistent?

Because Xwayland isn't unique to cosmic-comp and icon paths are unique to each app? I hope I'm not misunderstanding what you said, but it sounds a lot like satire (I'm not good with tone).

---

Very few people would use cosmic-comp without using the cosmic nixos module, and with my napkin math, those folks are _probably_ less likely to want xwayland IMO. Either way, this is simply a bikeshedding thread.

As a downstream user of the entire cosmic bundle, I don't really care whether I get xwayland from a derivation or from the module, as long as I fetch everything from the cache.

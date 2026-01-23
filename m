From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapNeovimUnstable: configure plugins via lua code instead of vimL
Date: Fri, 23 Jan 2026 16:54:44 +0000
Message-ID: <402968.c3791242158@nixpkgs.nixlore.dev>
In-Reply-To: <402968@nixpkgs.nixlore.dev>
References: <402968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402968#issuecomment-3791242158
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> having some feature to easily manipulate files in the runtimepath as well.

what would be the motivation ? ditch autocommands ?

I am using home-manager to configure my config (and I am quite happy about it) but I would like to bring some of its benefits to the nixpkgs wrapper.

@leguteape if you are still motivated let me know. I do think to handle the complexity of neovim configuration, https://github.com/NixOS/nixpkgs/issues/358552 would be nice. I am unlikely to do it myself (I have other priorities) but I can help/discuss someone motivated. Feel free to ask any question in the issue or on matrix (same nickname)

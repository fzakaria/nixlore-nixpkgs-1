From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapNeovimUnstable: configure plugins via lua code instead of vimL
Date: Tue, 13 May 2025 04:55:31 +0000
Message-ID: <402968.c2875048774@nixpkgs.nixlore.dev>
In-Reply-To: <402968@nixpkgs.nixlore.dev>
References: <402968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402968#issuecomment-2875048774
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For home manager the plugins option is a list of plugins, where one plugin, similarly to here, can either be a derivation or an attrset with a key `plugin` and `config` but the programming language of the `config` text is decided by a third `type` key.  Additionally they have a `runtime` key in order to write more files into the `&rtp`.

Would you prefer this style eve though it diverges from the style of the `neovimRcContent` and `luaRcContent` arguments of the unstable wrapper?

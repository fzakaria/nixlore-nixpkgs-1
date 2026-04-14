From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapNeovimUnstable: configure plugins via lua code instead of vimL
Date: Tue, 14 Apr 2026 00:31:00 +0000
Message-ID: <402968.c4240475815@nixpkgs.nixlore.dev>
In-Reply-To: <402968@nixpkgs.nixlore.dev>
References: <402968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402968#issuecomment-4240475815
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done in https://github.com/NixOS/nixpkgs/pull/507984. Add `type = "lua";` in your plugin config

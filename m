From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Sun, 10 Mar 2024 15:57:55 +0000
Message-ID: <286184.c1987277766@nixpkgs.nixlore.dev>
In-Reply-To: <286184@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#issuecomment-1987277766
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven’t had time to test it yet sadly but I think I applied all the changes you requested. ~~I also omitted the `default = null;` from the declared options again since I don’t think that was needed in the first place~~ – I’d keep the facility to explicitly specify options as `null` to omit them from the generated Dovecot configuration, since it allows users to explicitly unset options that would otherwise be set by some NixOS module.

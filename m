From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Tue, 30 Apr 2024 22:49:33 +0000
Message-ID: <286184.c2087654261@nixpkgs.nixlore.dev>
In-Reply-To: <286184@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#issuecomment-2087654261
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo There used to be a migration path for these options initially, but I removed it after realizing that those options never have been in NixOS stable. (cf https://github.com/NixOS/nixpkgs/pull/286184#issuecomment-1981864500)

You are attempting what RaitoBezarius asked for there, right? (I hadn’t heard of SNM before, these changes – and some – are for Modoboa, which I’ve privately packaged.)

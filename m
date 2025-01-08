From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Wed, 08 Jan 2025 06:03:19 +0000
Message-ID: <371977.c2576820251@nixpkgs.nixlore.dev>
In-Reply-To: <371977@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#issuecomment-2576820251
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, the package isn't formatted properly. Please make sure you are using `nixfmt`, as `alejandra` is not RFC compliant (I know from experience).
> 
> I use it like `, nixfmt pkgs/by-name/si/sirula/package.nix`, maybe comma is not using `nixfmt-rfc-style` for this but `nixfmt-classic` or something? 

Thats odd, should be the correct usage...
Perhaps try using `nix-shell -p nixfmt-rfc-style` to ensure you're getting the correct one?

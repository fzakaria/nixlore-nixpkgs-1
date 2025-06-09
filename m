From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mailspring
Date: Mon, 09 Jun 2025 17:49:39 +0000
Message-ID: <414188.rc2136191086@nixpkgs.nixlore.dev>
In-Reply-To: <414188.rc2135745360@nixpkgs.nixlore.dev>
References: <414188@nixpkgs.nixlore.dev> <414188.rc2135745360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414188#discussion_r2136191086
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mailspring.nix b/nixos/modules/programs/mailspring.nix
> @@ -0,0 +1,129 @@
> [...]
> +        "gnome-keyring"
> +        "gnome-libsecret"
> +        "kwallet"
> +        "kwallet5"
> +        "kwallet6"
> +        "pass"
> +      ];
> +      description = "e.g. kwallet6 or gnome-libsecret";

nothing in this pr was actually produced by an llm. Tbh nix is still something new to me but still I wanted to make the effort so others could profit of me solving a problem I had. The descriptions mainly were from what `mailpring --help` will give you and they seem to use periods sometimes and sometimes not.
The problem arose from me having switched from kde to hyprland recently made it necessary that I specify the password-store to not having to set up every account again. This can only be done with flags on mailspring (as various other options that are in this PR)
I also did check other modules but did not find anything where the settings would set flags to the package that is being used. So I asked in Discord as well googled (I think I found someting in the NixOS discourse but am not sure anymore). 
Basically wrapping the original package was suggested and that is what I did. As mentioned before nix is not core proficiency and I am always open to learn if you have something to point me to that solves the issue more elegantly. However I would appreciate it if people that take the time to contribute even if it may not meet your quality standards would be met with contructive criticism and a little more respect (I think that's in  your standards as well 😉) Like I said. More than happy to learn and looking forward to contribute in a way that helps the community.

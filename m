From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Just Perfection Gnome Extension - locks up system on login
Date: Wed, 12 Mar 2025 00:25:14 +0000
Message-ID: <333079.c2716033640@nixpkgs.nixlore.dev>
In-Reply-To: <333079@nixpkgs.nixlore.dev>
References: <333079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333079#issuecomment-2716033640
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I configure my dconf stuff using the system module, so maybe that disabled that pill? Not sure.
> 
> Maybe if you also enable [dconf lockdown](https://help.gnome.org/admin/system-admin-guide/stable/dconf-lockdown.html.en) for the keys. But looking at the GNOME Shell source, I see no code that would handle that:
> 
>     * https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/47.5/js/ui/panel.js?ref_type=tags#L545
> 
>     * https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/47.5/js/ui/status/darkMode.js?ref_type=tags#L48
> 
>     * https://gitlab.gnome.org/search?search=is_writable&nav_source=navbar&project_id=546&group_id=8&search_code=true&repository_ref=47.5
> 
> 
> Just to be clear, are you saying that you can reproduce the missing pill after re-logging in with Shell extensions disabled?

That's right, yes. No, I don't have dconf locked. However, I do do some custom theming using `stylix`, so maybe it's related to that? My config is here: https://github.com/henry-hiles/nixos

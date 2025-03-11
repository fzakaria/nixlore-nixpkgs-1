From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Just Perfection Gnome Extension - locks up system on login
Date: Tue, 11 Mar 2025 13:41:09 +0000
Message-ID: <333079.c2714332378@nixpkgs.nixlore.dev>
In-Reply-To: <333079@nixpkgs.nixlore.dev>
References: <333079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333079#issuecomment-2714332378
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a specific reason why dark mode is missing in NixOS, as mentioned [here](https://gitlab.gnome.org/jrahmatzadeh/just-perfection/-/issues/258#note_2362718)?
> 
> It should work out of the box. Just double checked in a fresh VM.
> 
> The only thing besides extensions I can think of is that initialization is slow (e.g. waiting for some D-Bus response) and the extension gets loaded before that.
> 
> But if you say you are never seeing the pill in QS even with all extensions disabled, it will require investigation of the GNOME Shell source.

I configure my dconf stuff using the system module, so maybe that disabled that pill? Not sure.

From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-sugar-dark: init at 1.2
Date: Wed, 27 Mar 2024 22:30:05 +0000
Message-ID: <298921.c2024096189@nixpkgs.nixlore.dev>
In-Reply-To: <298921@nixpkgs.nixlore.dev>
References: <298921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298921#issuecomment-2024096189
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leon-erd 

I think I'd need some help implementing that properly. The issue is that theme.conf is always used. Basically there's no default values. So if I try the usual iniFormat.generate bla bla it won't work because the defaults are overriden. Now I could either read the ini format from the src into a set and then // them (but there's no fromIni so that won't work) or alternatively I could copy the whole default config into a attribute set... which honestly, The ability to overwrite a background wallpaper is not worth that much maintenance effort. Copy pasting the values every time the theme gets an update is not feasable (or at least I'm not willing to do that).

Note that I've only spent around 2 weeks in the nix ecosystem, so maybe my limited knowledge prevents me from coming up with a better solution.

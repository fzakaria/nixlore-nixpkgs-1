From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k9s: use finalAttrs, renew, ship skins
Date: Tue, 15 Jul 2025 01:31:10 +0000
Message-ID: <424624.c3071605637@nixpkgs.nixlore.dev>
In-Reply-To: <424624@nixpkgs.nixlore.dev>
References: <424624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424624#issuecomment-3071605637
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @katexochen do the skins work for you as-is with this change? I added
> > ```
> > ui:
> >   skin: red
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > to my `config.yaml`, but it didn't seem to do anything. when I copied the skins to `~/.config/k9s/skins` that line did work.
> 
> No, this is not working out of the box. But you could link `~/.config/k9s/skins -> ${k9s}/share/k9s/skins`, for example in an activation script. This way, you can easily consume upstream skins without copying and skins will be updated. I'll check if I can integrate that in home manager.

Makes sense -- thanks.

From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Mon, 08 Apr 2024 21:45:18 +0000
Message-ID: <302059.c2043693602@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2043693602
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Update: I tried out the following, as mentioned in the linked issue:
> > ```
> >   boot.kernelParams = [
> >     "initcall_blacklist=simpledrm_platform_driver_init"
> >   ];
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
> > And this seems to solve it. Although this way I didn't see any kernel logs on boot, which had me concerned for a second.
> 
> Update on this: I had to revert to an older generation because Helldivers 2 did not start through steam. May be unrelated, but without this param the kernel logs were showing up again on boot. Not sure what's going on there

today everything worked fine with the settings, may have been an unrelated nixpkgs update tha caused the issues and not the kernel param

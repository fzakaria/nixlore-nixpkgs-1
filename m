From: "amatrelan" <amatrelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland crashes on startup
Date: Tue, 16 Apr 2024 15:20:47 +0000
Message-ID: <301892.c2059351264@nixpkgs.nixlore.dev>
In-Reply-To: <301892@nixpkgs.nixlore.dev>
References: <301892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301892#issuecomment-2059351264
X-GitHub-Login: amatrelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I had a similar problem, i fixed it by allowing read/write/execute to `/user/share`
> > 
> > 
> > Did you put `777` on that or some other rule?
> > edit: put 777 for now, and now Hyprland works just fine.
> 
> Can you provide an example of what you did here? My system doesnt have a `/user/share` directory, so I am a little confused

Folder name is actually `/usr/share` if you don't have it you can create as root

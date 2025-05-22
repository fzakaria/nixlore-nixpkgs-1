From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: Icon does not display correctly in KDE taskbar/menu
Date: Thu, 22 May 2025 21:23:25 +0000
Message-ID: <409406.c2902605378@nixpkgs.nixlore.dev>
In-Reply-To: <409406@nixpkgs.nixlore.dev>
References: <409406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409406#issuecomment-2902605378
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this. I'm not too familiar with KDE; is it also using [this same format](https://wiki.archlinux.org/title/Desktop_entries#Icons) for desktop entries? At some point, I believe around when beeper switched to the texts.com base, only a single icon was generated. 

I'm inclined to agree with your guess - the fact that you have the desktop entry but the icon is blank tells me it has to do with the icon. 

For some period, there was a rogue script we had to remove that was causing an extra, incorrect desktop entry to be created. To be safe, there's nothing in your home directory as per [this comment](https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2774596232) by @ymstnt 

Also, are you on NixOS + home manager?

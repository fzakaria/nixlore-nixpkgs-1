From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Mon, 03 Nov 2025 11:29:33 +0000
Message-ID: <385497.c3480054491@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-3480054491
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce this. Running COSMIC DE & COSMIC greeter. Effectively:
> 
> ```
> {
>   services.displayManager.cosmic-greeter.enable = true;
>   services.desktopManager.cosmic.enable = true;
>   services.kmscon = {
>     enable = true;
>     hwRender = true;
>   };
> }
> ```
> 
> I've been running it this way for months and have not noticed any issues.

Launch a graphical application under kmscon. Enjoy the clusterfuck that ensues

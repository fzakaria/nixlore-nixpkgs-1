From: "siryoussef" <siryoussef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet-gui: not opening
Date: Mon, 16 Jun 2025 20:47:58 +0000
Message-ID: <416549.c2978083781@nixpkgs.nixlore.dev>
In-Reply-To: <416549@nixpkgs.nixlore.dev>
References: <416549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416549#issuecomment-2978083781
X-GitHub-Login: siryoussef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > blivet-gui doesn't start from it's icon on my kde-plasma, the created desktop icon is faulty (it fails giving an error: can't find /usr/bin/blivet-gui) ,
> 
> Sounds like we need to patch the path there
> 
> 
> 
> > from the terminal it tries to launch the gtk app but fails with the error in the log
> 
> That looks like you need to install LVM?

I installed lvm (enabled services.lvm.enable) , but still the same!

From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 21:06:44 +0000
Message-ID: <286522.c1971962190@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1971962190
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I noticed is that Application Launcher does not show new applications I recently installed. Applications that I recently uninstalled still show up with blank icons, clicking them does not work obviously.
> 
> I just noticed kmail was not installed so I added it to my nix config and rebooted. But it still does not show up in the application menu.

I now have this reproduced on two devices. Still unsure on the cause

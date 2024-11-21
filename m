From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings commandLineArgs on an overlay for vscode breaks the ability to open files thru the cli with it
Date: Thu, 21 Nov 2024 18:43:01 +0000
Message-ID: <357956.c2492001558@nixpkgs.nixlore.dev>
In-Reply-To: <357956@nixpkgs.nixlore.dev>
References: <357956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357956#issuecomment-2492001558
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't seem to reproduce this with this in `environment.systemPackages`
> 
> ```
>   (pkgs.vscode.override {
>     # if keyring does not work, try either "libsecret" or "gnome"
>     commandLineArgs = ''--password-store=gnome-libsecret'';
>   })
> ```

huh, that's weird. I have an overlay on nixpkgs.overlay for my user with home-manager as a module. how does the script for vscode look like for you? I've no idea what's going on

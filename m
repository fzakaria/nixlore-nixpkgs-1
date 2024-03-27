From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: tcmalloc issue in older native source games
Date: Wed, 27 Mar 2024 21:32:27 +0000
Message-ID: <292139.c2024027628@nixpkgs.nixlore.dev>
In-Reply-To: <292139@nixpkgs.nixlore.dev>
References: <292139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292139#issuecomment-2024027628
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Was the developers of mesa notified about this bug?
> 
> This is not the mesa bug, it is just steam bundling old version of tcmalloc.so

Where is that library located?

I see these `libtcmalloc.so`:
* `.var/app/com.valvesoftware.Steam/.local/share/Steam/steamapps/common/SteamVR/tools/steamvr_environments/game/bin/linuxsteamrt64/libtcmalloc_minimal.so.0`
  - Only used in VR environments?
* `/var/lib/flatpak/app/com.valvesoftware.Steam/x86_64/stable/98f034b154eed70b957bedcba0a5ce3785e70999b4aef85e1f6dd66f2eb15ff7/files/lib32/libtcmalloc_minimal.so.4.5.16`
  - Only used for x86-32
  
Is TF2 an x86-32 binary, not x86-64?

From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Thu, 09 Jan 2025 16:59:19 +0000
Message-ID: <368739.c2580820774@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2580820774
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure what exactly and how exactly `nix-shell` pins, but anything built from Nixpkgs will end up in the store (and things installed via `pip` into ` venv` are presumable in `/home/`)

I see..
So, as you said Python libraries are stored in /home itself (which are used from pip), while rust is _probably_ stored in / since i directly used nixpkgs from nix-shell (Still not sure).

> `--optimise` create hardlinks, maybe you have done something right.
> I guess in the worst case you can unpin and GC your shells, then update the system, then rebuild the shells, should work.

Yeah i have used it before the issue arrised, but after the small side of issue got fixed (`nixos-rebuild`), i haven't tried it yet thinking it might make it worse in finding out the issue..
Do you want me to optimise it?
 
Also just a quick question,
I never bothered to figure this out since i never cared much but i never had a trash section in my file manager (Ranger/Thunar)
so everytime i deleted something in thunar, i never had a way to recover it,
And i tested it with nautilus, and in there it shows trash option but i cant access it, showing trash location doesn't support it,
Is it something linked with that?

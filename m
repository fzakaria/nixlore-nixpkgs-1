From: "Nubca" <Nubca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wallpaper previously working via "services.xserver.desktopManager.wallpaper.mode" quit working after update.
Date: Tue, 02 Jul 2024 15:53:23 +0000
Message-ID: <323923.c2203634877@nixpkgs.nixlore.dev>
In-Reply-To: <323923@nixpkgs.nixlore.dev>
References: <323923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323923#issuecomment-2203634877
X-GitHub-Login: Nubca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 

> What desktop environment do you use?
> 
> Personally, I would just remove the option as I think it is a hack that does not compose well with different DEs, resulting in issues like this.

Thank you for your reply.

I use Qtile. This option was working great on all three computers for my whole time on NixOS until a recent update. I can fix it in a variety of ways, of course, but wanted to do it "the Nix-way." 

I think we should either make the option reliable or depreciate the option. Or, at a minimum, make a note in the documentation to its limited-use cases and maybe link to another method.

Thanks again. I hope to learn enough that someday I can understand the inner workings sufficiently that I could efficiently diagnose what the cause it and assess what it would take to fix it.

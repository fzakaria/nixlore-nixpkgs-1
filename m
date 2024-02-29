From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 18:29:01 +0000
Message-ID: <286522.c1971715851@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1971715851
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing I noticed is that Application Launcher does not show new applications I recently installed. Applications that I recently uninstalled still show up with blank icons, clicking them does not work obviously.
> 
> This was the case with Plasma 5 too, I think? The reason is that the list of installed applications is only updated by the session setup script that gets run once when you log in.
> 
> KMail does show up for me (manually installed as well).

Fully rebooting the system does not cause it to run.

> It should generally pick things up automatically, but if it doesn't, running `kbuildsycoca6` should refresh things.

This did not work, it output `kbuildsycoca6 running...` and exited. Is there a systemd user service I can check?

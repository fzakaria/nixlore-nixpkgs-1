From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 12 Feb 2025 05:44:07 +0000
Message-ID: <368739.c2652721652@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2652721652
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep that solved it, but i am curious on how exactly did you accurately find the package?
I did _over the top_ google search, but i couldnt exactly find it except vulnerabilities related issues..

Also just did `sudo nixos-rebuild switch --upgrade-all` after 2 weeks
And it required more space than ever (Approx 13Gib) to update which is fine tbh, 
But what i dont understand is, 
i simply updated the packages and after `sudo nixos-rebuild switch --upgrade-all` 
i did `sudo nix-collect-garbage -d`
Which cleared only 1Gib
And took 6 Gib more than what was being taken originally.
**Granted i didnt restart yet and do `sudo nix-collect-garbage -d` yet.**

Do you have any idea why is it taking extra now?
Do i have to do something to remove this?

BTW just wanted to let you know, I am now trying to install arch linux on my friend's compact 128Gib pendrive now.

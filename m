From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins.addPlugins doesn't seem to work with IntelliJ Idea Ultimate 2024.1
Date: Sat, 02 Nov 2024 22:05:25 +0000
Message-ID: <304951.c2453194864@nixpkgs.nixlore.dev>
In-Reply-To: <304951@nixpkgs.nixlore.dev>
References: <304951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304951#issuecomment-2453194864
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tymscar I just rebuilt again using `master`, it does still work. For reference, here is my nix file (as .txt due to GitHub restrictions): [jetbrains.nix.txt](https://github.com/user-attachments/files/17608006/jetbrains.nix.txt)
> 
> It contains a fix I needed because #321247 isn't merged yet.

Thanks for the quick reply!
One thing I noticed different in this txt you've sent is that now you have `runHooks`. I've tried with those as well, and honestly it doesn't seem to help. I am also doing it using `master`.

Maybe I am doing something naively wrong, but if I go to where the app is installed, I can see the plugins there in the plugins folder. They just don't show up in the IDE.

Here is my relevant code, maybe you notice something strange? https://github.com/tymscar/dotfiles/blob/master/apps/home-manager/idea/default.nix

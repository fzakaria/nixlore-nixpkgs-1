From: "transgirllucy" <transgirllucy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Enable Flakes" installation option
Date: Thu, 02 Jan 2025 14:28:31 +0000
Message-ID: <370013.c2567859282@nixpkgs.nixlore.dev>
In-Reply-To: <370013@nixpkgs.nixlore.dev>
References: <370013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370013#issuecomment-2567859282
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would really like if there was an dedicated ISO or, even better, some option in the installer which would "activate" flakes (have the experimental features line for flakes in `configuration.nix` by default), create a system flake in `/etc/nixos` and remove all nix-channels by default.
> 
> The main reason I want something like this is because I want to recommend NixOS to my friends and flakes being something you have to manually set up is a big problem with that idea. Using [Nix software center](https://github.com/snowfallorg/nix-software-center) (although it is very broken) or just imperatively installing packages using `nix profile` really should be no issue to new Linux or new NixOS users (with minimal guidance).
> 
> NixOS is a genius distro and it's imperative features are equally important as it's declarative. New users expect their operating system to work in a simple, imperative way. Whenever they want to delve deeper into the declarative approach there is always a whole world of powerful features for them to discover.
> 
> I understand most NixOS users are power users and developers but I still think there is great potential here for new Linux users to begin their journey. I mean just compare setting up, for example VMs, Nvidia GPU drivers/configuration, waydroid or something else on Arch vs NixOS, on Arch it is a whole endevour with all the commands you have to execute and all the files you have to edit (altough it is all well documented). While on NixOS it is just adding a few lines to a text file and executing one command. I would imagine that new Linux users would prefer the latter approach.
> 
> A Flake enabled ISO or installer option would simplify their experience so they don't have to set up Flakes manually. Also, investing in projects like Nix Software Center so new users have a proper app store would also greatly improve the new user experience. Couple that with a general focus on expanding [the wiki](https://wiki.nixos.org/wiki/NixOS_Wiki) or creating/promoting guide videos and we can seriously start considering NixOS as a genuine Linux beginner distro (with it also being the best developer/power user distro).

i think flakes is not stable enough for that

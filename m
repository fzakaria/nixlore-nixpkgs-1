From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord with Vencord not working/ app is damaged
Date: Thu, 14 Nov 2024 19:05:39 +0000
Message-ID: <355950.c2477202652@nixpkgs.nixlore.dev>
In-Reply-To: <355950@nixpkgs.nixlore.dev>
References: <355950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355950#issuecomment-2477202652
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's the case, then you will have to log out of macOS, log in, then sudo nix store delete /nix/store/....-Discord and rebuild your system to download Discord again

Ahh I see, okay, I will try that :) Just got some issue about the store still being active (even after logout)

> To avoid all of this mess in the future, make sure to run Discord first from the terminal (by just running discord) so it runs the Python script (https://github.com/NixOS/nixpkgs/blob/7421ff3aa29d1a7da7bf0302b9e640cab064fb67/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py) that adds SKIP_HOST_UPDATE to settings.json (in ~/Library/Application\ Support/discord), so you don't get "tricked" into accidentally updating Discord on Nix and breaking your Vencord install

good to know, will do that, thanks for the info :)

From: "mairs8" <mairs8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Emulator not working on NixOS unstable
Date: Tue, 14 Nov 2023 08:50:05 +0000
Message-ID: <267176.c1809776103@nixpkgs.nixlore.dev>
In-Reply-To: <267176@nixpkgs.nixlore.dev>
References: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176#issuecomment-1809776103
X-GitHub-Login: mairs8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes I followed the guidelines to create virtual device in android studio. I only mentioned the command line as I was trying different options/debugging. 

I tried getting an error log from android studio but it doesn't show anything in the logcat. It looks like it is not even able to connect to the avd and hence no error log. 

Some other points that I think could be causing the issue:
- do i need to change any environment variables.
- do i need to change any setting in android studio e.g. to make sure it works with the nixos file hierachy.
- i do not have Wifi working. i know this is needed for a physical device but didn't think i need this for an avd. 
- I am using hyprland desktop which is Wayland compositor (the emulator was working on my arch + hyprland setup however).
- I am using flakes and home-manager.

Are you able to share the working .nix xonfiguration you are using? If this doesn't work on my machine then I can only imagine it is something outside of nix configuration (android studio settings/environment variables).

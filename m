From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 03 Jan 2025 11:52:21 +0000
Message-ID: <368739.c2569108246@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2569108246
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore the warning but here is the output of successful fix:

```
sudo nixos-rebuild switch --upgrade-all 
unpacking 2 channels...
unpacking 2 channels...
unpacking 2 channels...
unpacking 'https://github.com/nix-community/home-manager/archive/release-24.11.tar.gz' into the Git cache...
building Nix...
building the system configuration...
evaluation warning: Kihsir profile: You are using

                      Home Manager version 24.11 and
                      Nixpkgs version 25.05.

                    Using mismatched versions is likely to cause errors and unexpected
                    behavior. It is therefore highly recommended to use a release of Home
                    Manager that corresponds with your chosen release of Nixpkgs.

                    If you insist then you can disable this warning by adding

                      home.enableNixpkgsReleaseCheck = false;

                    to your configuration.
activating the configuration...
setting up /etc...
reloading user units for Kihsir...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
```

i am pretty sure, 
this bug doesn't require you to have to have `neovim`
and can do with `vim` as well

Dont know about `nano` tho..
However `nano` does get affected after the bug tho
Since i was unable to `copy-paste` in `nano` as well showing `no space left`

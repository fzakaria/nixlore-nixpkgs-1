From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Sun, 01 Sep 2024 22:07:48 +0000
Message-ID: <338703.c2323513706@nixpkgs.nixlore.dev>
In-Reply-To: <338703@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#issuecomment-2323513706
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if I have even seen the update available notification on Linux? Are you seeing this on Darwin?
> 
> Regardless I think there is a policy that we could turn on to disable auto updates via `programs.chromium`.
> 
> https://chromeenterprise.google/policies/#DeviceAutoUpdateDisabled

The policy you linked said it's only for Google ChromeOS.

I'm seeing this on Linux (NixOS). I'm on NixOS 24.05 but I keep google-chrome-stable at the release version.
You probably don't see if it you have it on unstable I'd imagine?

References for the flag I set: 
https://stackoverflow.com/a/65610191 
https://github.com/search?type=code&q=simulate-outdated-no-au+lang%3Anix

FWIW I also install google-chrome via `pkgs` and not `programs`. 
I think it makes sense to disable it here via commandLineArgs & I found evidence suggesting this approach is what is recommended (see links above)

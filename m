From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: 1.0.0-alpha.0 -> 1.1.0
Date: Thu, 21 Mar 2024 20:56:38 +0000
Message-ID: <296846.c2013720877@nixpkgs.nixlore.dev>
In-Reply-To: <296846@nixpkgs.nixlore.dev>
References: <296846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296846#issuecomment-2013720877
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 296846` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package built:
> 
> You accidentally removed `pop-launcher` which is a runtime requirement
> 
> ```
> ❯ ./results/onagre/bin/onagre
> 2024-03-19T11:53:15.136749Z  INFO onagre: Starting onagre
> 2024-03-19T11:53:15.136822Z ERROR onagre::app::style: Failed to parse theme "/home/user/.config/onagre/theme.scss": Failed to open config file
> 2024-03-19T11:53:15.136831Z  WARN onagre::app::style: Failing back to default theme
> 2024-03-19T11:53:15.164041Z ERROR onagre::app::subscriptions::pop_launcher: Failed to start pop-launcher backend.
> 2024-03-19T11:53:15.164052Z ERROR onagre::app::subscriptions::pop_launcher: Make sure either pop-launcher or onagre-launcher is installed.
> 2024-03-19T11:53:15.164057Z ERROR onagre::app::subscriptions::pop_launcher: See: https://github.com/pop-os/launcher or https://github.com/onagre-launcher/launcher
> ```

fixed

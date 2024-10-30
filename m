From: "fynn-kropp" <fynn-kropp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing Plasma Browser Integration does not add its native messaging hosts to the ./mozilla/native-messaging-hosts directory
Date: Wed, 30 Oct 2024 15:18:02 +0000
Message-ID: <352248.c2447506030@nixpkgs.nixlore.dev>
In-Reply-To: <352248@nixpkgs.nixlore.dev>
References: <352248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352248#issuecomment-2447506030
X-GitHub-Login: fynn-kropp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What Firefox version are you using?

I'm using the most recent "default" Firefox version that you get by setting `programs.firefox.enable = true`. That should be Version 131.0.3. The Plasma Browser Integration package version is 6.0.5.


> You linked the old wiki, the instructions there might be outdated.
> 
> Also we have zero integration with home-manager and don't provide any support regarding it's settings.

You're totally right, that's my bad. I've updated the links to the new wiki. The instructions have stayed the same, though, so that should not have made a difference.
Regarding Home Manager, I'm not using it for this. As mentioned above, I've installed Firefox via the system config rather than via Home Manager. I just saw people mentioning it as a solution in the issue I linked earlier, so I wanted to pre-empt that by saying that I tested it and it didn't change anything.

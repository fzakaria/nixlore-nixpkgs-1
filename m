From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 27 Nov 2024 08:42:41 +0000
Message-ID: <287923.c2503258305@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2503258305
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding (could not reply there) https://github.com/NixOS/nixpkgs/pull/357000#issuecomment-2501831870

Legal notice was added as my train of thought went, let's add all the cli options as explicit options, and let all the rest just be set through the rfc42 style settings. (Legal notice I think might have just showed up in a log as an option and not necessarily in the help message).  I do think the config file takes presidence over launch flags though.  


My take on the config file was that it should probably just stay mutable, and either apply a diff of changes like discussed above, or just override the config at service relaunch. (Thought I will not argue against anyone or any work done) 

Edit: in my testing the config file seemed to be properly owerwritten at least on rebuild if you changed options in the settings. 

Edit: would be cool to see a nixos native way of binding a interface with systemd, if one doesn't fully trust the binding innside qbittorrent. (At least think systemd had options for this) 

I'd be happy to contribute some tests or other work, when I get the time again.

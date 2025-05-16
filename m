From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option for password unlock retries + fix annoying issue
Date: Fri, 16 May 2025 09:27:08 +0000
Message-ID: <407078.c2886172889@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078#issuecomment-2886172889
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened an issue upstream but I believe we have to address this somehow in the meantime. 

In one hand, yes, it may be considered as me pushing an opinionated default. 
In the other, it doesn't match the expectations of the user when using scripted initrd (which I think most distros do?), and it's been something that's been annoying me for too long (and Google/DuckDuckGo/Bing weren't very helpful, which added salt to injury), considering that all my systems are encrypted and some of them are slow to boot (which makes restarting painful).

Maybe for now we could instead have an option that makes it so if it's toggled on all devices will have `tries=0`?

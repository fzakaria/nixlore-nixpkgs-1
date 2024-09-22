From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpt4all: GPU not detected
Date: Sun, 22 Sep 2024 04:28:06 +0000
Message-ID: <298997.c2365458189@nixpkgs.nixlore.dev>
In-Reply-To: <298997@nixpkgs.nixlore.dev>
References: <298997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298997#issuecomment-2365458189
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried reproducing what the gpt4all AUR package does. I can't seem to get it to work. My hunch is some sort of run-time dependency in regards to vulkan support not being there.

Edit: I may just move to ollama + open-webui 
gpt4all being a native application is nice, but it's not as good :(

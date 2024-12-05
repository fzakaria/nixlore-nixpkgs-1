From: "luxus" <luxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.litellm: 1.53.9 -> 1.58.1
Date: Thu, 05 Dec 2024 07:27:00 +0000
Message-ID: <345561.c2519449278@nixpkgs.nixlore.dev>
In-Reply-To: <345561@nixpkgs.nixlore.dev>
References: <345561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345561#issuecomment-2519449278
X-GitHub-Login: luxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @happysalada 
thanks for the fast response
i want actually use litellm as a proxy https://docs.litellm.ai/docs/simple_proxy to have individual keys and be able to add azure openai and track costs.
and with the turnaround time until a package is available in unstable, it was making sense to me to use the newest release. 
i didn't know about the fragile dependency of aider on litellm

but i think about to switch to dockers for convenience. 
all this ai packages are moving so fast and depending on so many packages (see open-webui when u try to install functions that need some packages)

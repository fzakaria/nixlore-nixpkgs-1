From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 31 May 2025 11:00:52 +0000
Message-ID: <402112.c2924946545@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2924946545
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How does this compare to @MatthewCroughan's [derivation](https://github.com/nixified-ai/flake/tree/master/flake-modules/projects/comfyui) in https://github.com/nixified-ai/flake?
> 
> Was there something in particular you wanted me to address with that project?

Its attention to non-functional requirements; maintainability (one example mentioned by Matthew above) and security (e.g. planning for users using malicious [custom nodes](https://labs.snyk.io/resources/hacking-comfyui-through-custom-nodes/)) come to mind.

> I'll admit I'm rapidly running out of steam to work on this - everything seems to be in order and it's been dragged out for weeks.

It's the only other serious attempt to Nixify ComfyUI that I know about, sorry to have brought it to your attention late in the game!

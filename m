From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlauncher: Fails to launch Minecraft 1.20.6: GLFW Failed to detect any supported platform
Date: Thu, 13 Jun 2024 19:21:48 +0000
Message-ID: <319632.c2166604105@nixpkgs.nixlore.dev>
In-Reply-To: <319632@nixpkgs.nixlore.dev>
References: <319632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319632#issuecomment-2166604105
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. I'm not able to reproduce this issue with the same configuration you've mentioned:
- ATLauncher version `3.4.36.4`
- Minecraft version `1.20.6`
- Proprietary NVIDIA drivers on X11

As an initial debug attempt, could you run `steam-run atlauncher` and see if that fixes your issue? If it does, then there's some missing library and I can try to find what that is.

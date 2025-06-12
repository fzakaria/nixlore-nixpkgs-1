From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-plugin (github-copilot)
Date: Thu, 12 Jun 2025 09:16:22 +0000
Message-ID: <400317.c2965793201@nixpkgs.nixlore.dev>
In-Reply-To: <400317@nixpkgs.nixlore.dev>
References: <400317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400317#issuecomment-2965793201
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SamueleFacenda, thanks a lot for your help!
Your tip with not splitting the plugins worked!
https://github.com/pbek/nixcfg/commit/90f8b08d9f493e4545da29dbb06adb39469c926a
The copilot plugin now shows up as a bundled plugin!

![Image](https://github.com/user-attachments/assets/cdd6b703-cd29-4c50-b5c2-1b99647869fa)

So, your overlay finally works for me!

#### If anyone wants to mimic what I did:
Here I add overlays to my `flake.nix`: https://github.com/pbek/nixcfg/blob/90f8b08d9f493e4545da29dbb06adb39469c926a/flake.nix#L44-L85
This is my overlay: https://github.com/pbek/nixcfg/blob/main/overlays/jetbrains-plugins.nix
This is the module where I do all my JetBrains stuff: https://github.com/pbek/nixcfg/blob/main/modules/hokage/jetbrains.nix

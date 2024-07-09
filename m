From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlauncher: Fails to launch Minecraft 1.20.6: GLFW Failed to detect any supported platform
Date: Tue, 09 Jul 2024 15:11:57 +0000
Message-ID: <319632.c2217986126@nixpkgs.nixlore.dev>
In-Reply-To: <319632@nixpkgs.nixlore.dev>
References: <319632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319632#issuecomment-2217986126
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@UlyssesZh, could you please confirm that the above fix works for you as well? Meanwhile, I'll open a PR to fix this in the package itself.
```nix
(atlauncher.override { additionalLibs = [ xorg.libX11 xorg.libXcursor ]; })
```

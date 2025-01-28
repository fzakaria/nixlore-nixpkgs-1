From: "Erothas" <Erothas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris can't run games with ProtonGE installed from ProtonUpQt
Date: Tue, 28 Jan 2025 14:22:29 +0000
Message-ID: <372422.c2619144429@nixpkgs.nixlore.dev>
In-Reply-To: <372422@nixpkgs.nixlore.dev>
References: <372422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372422#issuecomment-2619144429
X-GitHub-Login: Erothas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon Could you please help me out here? I have tried just about everything I can, and nothing seems to work. I followed the umu-launcher instructions, and tried the following:

- I tried their flake's url, and yours.
- I tried having umu-launcher installed from nixpkgs (the 1.1.4 version one) alongside the flake version, and having it uninstalled.
- I symlinked whatever the output is from `whereis umu-launcher` to `~/.local/share/lutris/runtime/umu/umu-run`

None of the above attempts changed anything in Lutris. What exactly am I doing wrong here? Why is the symlink step not even mentioned in the NixOS installation section of umu-launcher github page?

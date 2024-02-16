From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: niri
Date: Fri, 16 Feb 2024 06:45:49 +0000
Message-ID: <262804.c1947842353@nixpkgs.nixlore.dev>
In-Reply-To: <262804@nixpkgs.nixlore.dev>
References: <262804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262804#issuecomment-1947842353
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IogaMaster you might wanna check out the `niri-flake` repo linked above for some inspiration on doing a niri module. (@sodiboo: looks like you hadn't specified a license there yet. 🙈)

~in the works. (i've asked in matrix channel, just to be sure i don't break niri's GPL when picking one)~ i was being overly cautious. GPL FAQ clearly covers this use case and it's a separate work. https://github.com/sodiboo/niri-flake/commit/73cc35f5c36bdeb8c007e7b4adb0546df468b019

i'll add that some inspiration for my own module comes from the Hyprland modules (nixos and home-manager alike), and those (as well as other established compositors) might be more relevant to nixpkgs rules? dunno really. my module is also missing some things, that i haven't fixed yet:

- vscode keyring? is this part of the compositor module even? currently, i just use the "weaker encryption" option because i didn't wanna deal with it anymore
- polkit? what do
- [unidentified issues]

From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Sun, 19 Jan 2025 17:32:56 +0000
Message-ID: <374613.c2600953737@nixpkgs.nixlore.dev>
In-Reply-To: <374613@nixpkgs.nixlore.dev>
References: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613#issuecomment-2600953737
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on stable (24.11) on a vanilla install with a totally new user (no `~/.bashrc`, everything as default). I'm launching gnome-terminal and foot from gnome (super key then type `foot` or `terminal`). I couldn't really be more vanilla than this 😀.

The terminal behaves fine with:

```
 programs = {
    gnome-terminal.enable = true;
  };
```

I then enable foot (which, by default, enables the bash integration which modifies `PS0`):

```
 programs = {
    foot.enable = true; 
    gnome-terminal.enable = true;
  };
```

...and the gnome-terminal now shows the undesirable characters.

From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: waybar
Date: Wed, 18 Sep 2024 04:49:18 +0000
Message-ID: <342717.c2357489990@nixpkgs.nixlore.dev>
In-Reply-To: <342717@nixpkgs.nixlore.dev>
References: <342717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342717#issuecomment-2357489990
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, closing for now. i forgot i have the `waybar` overlay setup and technically this error comes from my home-manager program config:
```
...
  style = ''
    ${builtins.readFile "${pkgs.waybar}/etc/xdg/waybar/style.css"}
...
```
although still probably related to recent waybar code it's not because of a specific nixpkgs pr or anything.

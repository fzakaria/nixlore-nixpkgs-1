From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken icons on `kdePackages.dolphin`
Date: Fri, 20 Sep 2024 05:13:45 +0000
Message-ID: <343063.c2362841090@nixpkgs.nixlore.dev>
In-Reply-To: <343063@nixpkgs.nixlore.dev>
References: <343063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343063#issuecomment-2362841090
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

figured it out
not a nixos issue

to solve this, set icon theme in `~/.config/kdeglobals`

```
[Icons]
Theme=Colloid-Dark
```

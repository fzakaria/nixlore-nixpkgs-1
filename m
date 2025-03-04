From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The KDE 6(.1) package lacks an option to set the default keyboard layout
Date: Tue, 04 Mar 2025 10:11:53 +0000
Message-ID: <335268.c2696938434@nixpkgs.nixlore.dev>
In-Reply-To: <335268@nixpkgs.nixlore.dev>
References: <335268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335268#issuecomment-2696938434
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using both `services.xserver.xkb.layout` and `services.xserver.xkb.extraLayouts` to use a custom layout file, and it works in the Plasma Wayland session. My `~/.config/kxkbrc` only contains:
```
[Layout]
Options=caps:ctrl_shifted_capslock
ResetOldOptions=true
```
So I am not sure why it wouldn't work for you.

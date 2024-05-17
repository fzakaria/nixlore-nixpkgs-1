From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Fri, 17 May 2024 15:15:00 +0000
Message-ID: <309075.r2063706719@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#pullrequestreview-2063706719
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay so I've tested in a quick way:

```
nix build github:fufexan/nixpkgs/hyprland#hyprland
ln -s $(realpath ./result) /tmp/hyprland-tmp-1
```

And then logout and change login command in greetd into `/tmp/hyprland-tmp-1/bin/hyprland`, and yeah it works (However, I observed that the output settings of kanshi and hyprland seemed to have a race, but the race with swww is solved, and input issue is gone too)

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>

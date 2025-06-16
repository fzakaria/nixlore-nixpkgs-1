From: "fisuri" <fisuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpi-imager: module "adwaita-dark" is not installed
Date: Mon, 16 Jun 2025 15:43:53 +0000
Message-ID: <416914.c2977140311@nixpkgs.nixlore.dev>
In-Reply-To: <416914@nixpkgs.nixlore.dev>
References: <416914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416914#issuecomment-2977140311
X-GitHub-Login: fisuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in nix repl, I see that qt.enable = true, although there is no mention of qt in the config besides stylix
```
nix-repl> nixosConfigurations.tyr.config.qt.enable
true
```

UPD: I noticed that adwaita-dark is in the style
```
nix-repl> nixosConfigurations.tyr.config.qt
{
  enable = true;
  platformTheme = "gnome";
  style = "adwaita-dark";
}
```

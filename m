From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 15:19:13 +0000
Message-ID: <413937.c2940438094@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940438094
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tried `gg` trunk:
```nix
gg-jj.overrideAttrs {
  src = fetchFromGitHub {
    owner = "gulbanana";
    repo = "gg";
    rev = "46ac46e3e8e3e7a3fdc3c2c31e63d91975072fb1";
    hash = "sha256-OxoWfssPsIUMK4HtHBDb60LGUIJdq3YOzhVaTbHH0q8=";
  }; 
}
```

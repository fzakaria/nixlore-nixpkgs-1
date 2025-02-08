From: "phillipzink" <phillipzink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cinnamon-desktop: printer applet in taskbar not functioning
Date: Sat, 08 Feb 2025 03:25:25 +0000
Message-ID: <380117.c2644465789@nixpkgs.nixlore.dev>
In-Reply-To: <380117@nixpkgs.nixlore.dev>
References: <380117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380117#issuecomment-2644465789
X-GitHub-Login: phillipzink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 
Thank you for the quick response! The path to the script was so helpful.

The applet.js uses python3, and it isn't installed as a dependency. I took a guess and installed python313, and now it's working!

```
  environment.systemPackages = with pkgs; [
    python313
  ];

```
Should some version of python3 be installed with cinnamon-desktop?

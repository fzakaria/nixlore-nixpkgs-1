From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 4.0.8.1874 -> 4.0.9.2244
Date: Mon, 02 Sep 2024 17:38:04 +0000
Message-ID: <338719.c2325140410@nixpkgs.nixlore.dev>
In-Reply-To: <338719@nixpkgs.nixlore.dev>
References: <338719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338719#issuecomment-2325140410
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tie I just ran the `updateScript` locally as
```
nix-shell maintainers/scripts/update.nix --argstr package sonarr
```
It did take awhile, maybe ~10 mins -- I walked away while it ran. 

FWIW I checked the [bot logs](https://r.ryantm.com/log/sonarr/2024-08-27.log) before opening the PR -- looks like it's trying to run the script, but I assume it's also timing out.

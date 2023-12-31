From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious settings are not applied
Date: Sun, 31 Dec 2023 21:06:27 +0000
Message-ID: <277359.c1873037533@nixpkgs.nixlore.dev>
In-Reply-To: <277359@nixpkgs.nixlore.dev>
References: <277359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277359#issuecomment-1873037533
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check the config that's being used like this:
```
sudo cat /proc/$(pgrep invidious)/environ | grep -z CONFIG
```

Does this include your settings?

Also ping @GaetanLepage and @999eagle :)

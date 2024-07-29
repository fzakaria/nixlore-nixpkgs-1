From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwsm: 0.17.0 -> 0.17.2, fix paths and deps by wrapping the binaries
Date: Mon, 29 Jul 2024 13:43:56 +0000
Message-ID: <330245.c2255989048@nixpkgs.nixlore.dev>
In-Reply-To: <330245@nixpkgs.nixlore.dev>
References: <330245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330245#issuecomment-2255989048
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added back `sway` and `hyprland` PATH injection as the package still won't work without them, even if I do something like

```
uwsm start -S /run/current-system/sw/bin/Hyprland
```

Perhaps we will find a solution in future, but for now I am inclined to keep it as a fallback.

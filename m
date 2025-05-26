From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Mon, 26 May 2025 09:12:02 +0000
Message-ID: <279434.c2909027938@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-2909027938
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suddenly hitting this on Plasma.

```
May 26 11:05:03 fool Discord[678432]: (objectpath '/org/freedesktop/portal/desktop/request/1_89/t',)
May 26 11:05:03 fool librewolf.desktop[678438]: Error: no DISPLAY environment variable specified
```

Restarting works.

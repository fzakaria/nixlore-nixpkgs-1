From: "frosklis" <frosklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex: access to media libraries not working anymore
Date: Sun, 12 Jan 2025 19:08:13 +0000
Message-ID: <313879.c2585882498@nixpkgs.nixlore.dev>
In-Reply-To: <313879@nixpkgs.nixlore.dev>
References: <313879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313879#issuecomment-2585882498
X-GitHub-Login: frosklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't know if related or it's the same bug. I have `/usr/share/movies` with some media files, it has rx permissions for everybody. And I have plex setup like this 

```
  services.plex = {
    enable = true;
    openFirewall = true;
    user = "plex";
    group = "plex";
  };
```

It says the folder is empty. Also, it looks like the folders I see from the web ui are not the ones in the server (also not the ones in the client).

First time using NixOS so no idea what I'm doing wrong.

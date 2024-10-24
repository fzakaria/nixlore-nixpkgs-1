From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mpvScripts.autosub
Date: Thu, 24 Oct 2024 13:57:43 +0000
Message-ID: <336986.c2435373130@nixpkgs.nixlore.dev>
In-Reply-To: <336986@nixpkgs.nixlore.dev>
References: <336986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336986#issuecomment-2435373130
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried it on a few files, but it seems subliminal just downloads random garbage. Given that, I don't see the point of packaging this script. I don't have the time to look into the problem with subliminal.

See e.g. this for what I mean:
```
yt-dlp ytsearch:3uDwjIBR9s4
subliminal download -l en *3uDwjIBR9s4*
mpv *3uDwjIBR9s4*
```

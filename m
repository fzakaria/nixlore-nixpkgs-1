From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Add passthru.updateScript
Date: Thu, 12 Jun 2025 16:27:02 +0000
Message-ID: <416072.c2967490402@nixpkgs.nixlore.dev>
In-Reply-To: <416072@nixpkgs.nixlore.dev>
References: <416072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416072#issuecomment-2967490402
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fmt-check workflow failure:
> 
> > pkgs/by-name/_1/_1password-gui/sources.json:
> > Wrong line endings or no final newline
> 
> ack. will fix this in update-sources.py.

```
% tail -c 1 sources.json | od -c
0000000  \n
0000001
```

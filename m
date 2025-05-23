From: "mr-bo-jangles" <mr-bo-jangles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Fri, 23 May 2025 08:15:12 +0000
Message-ID: <408902.c2903646199@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2903646199
X-GitHub-Login: mr-bo-jangles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is why my prowlarr just broke with:
```
May 23 08:35:10 <redacted> Prowlarr[620367]: NLog Exception: System.IO.IOException: The file '/var/lib/prowlarr' already exists.
```

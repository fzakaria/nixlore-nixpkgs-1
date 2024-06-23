From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvicorn: 0.29.0 -> 0.30.1
Date: Sun, 23 Jun 2024 16:40:14 +0000
Message-ID: <317304.c2185147867@nixpkgs.nixlore.dev>
In-Reply-To: <317304@nixpkgs.nixlore.dev>
References: <317304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317304#issuecomment-2185147867
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pkgs/by-name/me/mealie/package.nix
93:      ${lib.getExe pythonpkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
```

Test that mealie still works, because `uvicorn.workers` is now deprecated.

From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when loading RCDT provided by rPackages.RCDT
Date: Tue, 24 Sep 2024 19:34:44 +0000
Message-ID: <344213.c2372209356@nixpkgs.nixlore.dev>
In-Reply-To: <344213@nixpkgs.nixlore.dev>
References: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213#issuecomment-2372209356
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can indeed reproduce. Also I tried with RStudio using 

```
nix-shell -p "rstudioWrapper.override{packages = with rPackages; [ RCDT ];}"
```

and trying to load RCDT in RStudio makes it crash. But I don't get anything about the author names and such.

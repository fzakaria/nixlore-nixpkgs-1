From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfn-electron: init at 2.1.2
Date: Sun, 10 Nov 2024 10:19:58 +0000
Message-ID: <353887.c2466674725@nixpkgs.nixlore.dev>
In-Reply-To: <353887@nixpkgs.nixlore.dev>
References: <353887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353887#issuecomment-2466674725
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many electron apps in Nixpkgs don't ship their own version of Electron. Perhaps we can do the same here (i.e. the wrapper should run `${lib.getExe electron}` with the .asar as the argument

Upstream [explicitly doesn't build an ASAR](https://github.com/hmlendea/gfn-electron/blob/master/package.json#L13) for... *whatever reason*. It might work still, but it's not the configuration upstream supports

EDIT: Text appears completely blank while using an ASAR. Maybe that's why?
![image](https://github.com/user-attachments/assets/d14f255c-55b2-4dc1-991a-17b76ade6b8b)

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.6 -> 5.2.0, drop legacy builder
Date: Wed, 20 Mar 2024 09:45:55 +0000
Message-ID: <291646.c2009147810@nixpkgs.nixlore.dev>
In-Reply-To: <291646@nixpkgs.nixlore.dev>
References: <291646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291646#issuecomment-2009147810
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, I don't know what could be going wrong. 
Maybe it's some env-var.
Could you try running it in a clean environment?
```sh
env -i HOME=$HOME DISPLAY=$DISPLAY ./result/bin/gramps
```

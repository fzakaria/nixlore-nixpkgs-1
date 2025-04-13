From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] deepin: resolve compilation issues on qt 6.9
Date: Sun, 13 Apr 2025 14:45:09 +0000
Message-ID: <398294.c2799981275@nixpkgs.nixlore.dev>
In-Reply-To: <398294@nixpkgs.nixlore.dev>
References: <398294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398294#issuecomment-2799981275
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the change of base?

https://github.com/NixOS/nixpkgs/pull/398296 caused 2500+ rebuilds,  this patch is important for dde-shell. 
I have now changed the base to master, fix of dde-shell can only wait for the next staging-next

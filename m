From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.luit: refactor && migrate to pkgs/by-name
Date: Thu, 07 Nov 2024 18:51:28 +0000
Message-ID: <351492.c2462986217@nixpkgs.nixlore.dev>
In-Reply-To: <351492@nixpkgs.nixlore.dev>
References: <351492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351492#issuecomment-2462986217
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Treewide only `xquartz` and `xterm` depends on `xorg.luit`, I suppose the large amounts of rebuilds are coming from the reverse dependencies of `xterm`, we should do something about this.

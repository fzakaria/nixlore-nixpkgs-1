From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: fix build with `strictDeps = true;`
Date: Mon, 15 Jan 2024 15:35:16 +0000
Message-ID: <281042.c1892393056@nixpkgs.nixlore.dev>
In-Reply-To: <281042@nixpkgs.nixlore.dev>
References: <281042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281042#issuecomment-1892393056
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkg-config` isn't a compiler

Actually it is in some sense, `pkg-config` wrapper does use `targetPlatform` to locate .pc files of the correct platform.

From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron*: mark older versions as EOL
Date: Wed, 12 Jun 2024 23:31:28 +0000
Message-ID: <319252.c2164063621@nixpkgs.nixlore.dev>
In-Reply-To: <319252@nixpkgs.nixlore.dev>
References: <319252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319252#issuecomment-2164063621
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't we usually remove the EOL `electron-source` versions and mark the binary `electron_*-bin` version EOL? Not both?
> 
> See #295672 ([c45702d](https://github.com/NixOS/nixpkgs/commit/c45702dfc951818ae096aafc34b0eea990bc9a36) and [1f9c426](https://github.com/NixOS/nixpkgs/commit/1f9c426744ca908110a8ab392352c843ca07a7c3)).

I opened #319415 for what I meant, including version conditional cleanups in both the underlying `chromium` derivation and `electron-source`.

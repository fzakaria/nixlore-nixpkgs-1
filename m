From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: fix license
Date: Tue, 02 Apr 2024 21:48:57 +0000
Message-ID: <300817.c2033164062@nixpkgs.nixlore.dev>
In-Reply-To: <300817@nixpkgs.nixlore.dev>
References: <300817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300817#issuecomment-2033164062
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should add all licenses except for thirdparties?
> 
> https://github.com/KiCad/kicad-source-mirror/blob/master/LICENSE.README

I'm going by the text at the top of the doc, which says "a combined works as is will be governed under
the terms of the GPLv3 (or later)". I think that means that the package should just be listed as `gpl3Plus`. Also, the package in `./default.nix` is already `gpl3Plus`.

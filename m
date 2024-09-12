From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 12 Sep 2024 12:32:04 +0000
Message-ID: <327982.c2346158625@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2346158625
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zen doesn't use the same build system as Firefox, it uses a wrapper on top of it(? as I understand) called [surfer](https://github.com/zen-browser/surfer).

AFAIK `buildMozillaMach` won't work without re-implementing surfer or patching it heavily

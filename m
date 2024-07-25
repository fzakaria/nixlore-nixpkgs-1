From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: add version info
Date: Thu, 25 Jul 2024 10:06:22 +0000
Message-ID: <329140.c2249961071@nixpkgs.nixlore.dev>
In-Reply-To: <329140@nixpkgs.nixlore.dev>
References: <329140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329140#issuecomment-2249961071
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't in accordance with the docs, but I'm not sure what's the cleanest way to work around
```nix
sourceRoot = "${src.name}/klippy";
```

It's supposed to look something like `v0.12.0-267-g12cd1d9e-NixOS`

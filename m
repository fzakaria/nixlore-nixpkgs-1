From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scipy: 1.13.1 -> 1.14.0
Date: Sun, 30 Jun 2024 14:53:19 +0000
Message-ID: <322340.c2198588335@nixpkgs.nixlore.dev>
In-Reply-To: <322340@nixpkgs.nixlore.dev>
References: <322340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322340#issuecomment-2198588335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On *-darwin it complains
```
../scipy/meson.build:195:6: ERROR: Program or command 'xcrun' not found or not executable
```

/cc #322145;  example: https://hydra.nixos.org/build/264606152

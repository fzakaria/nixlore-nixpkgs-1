From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lilypond: modernise, enable docs
Date: Wed, 23 Apr 2025 02:23:12 +0000
Message-ID: <393173.c2822897291@nixpkgs.nixlore.dev>
In-Reply-To: <393173@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173#issuecomment-2822897291
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `boehmgc` for example would be a runtime dependency I think.

True, but unrelated to the error, I believe. When I remove `--disable-documentation`, some script is running a binary that doesn't exist.

```
Please check the logfile

  /build/source/Documentation/out-/nix/store/d0hciavqzqrhhyjwzjr34f5cn47zwdh0-lilypond-2.24.4/en/generate-documentation.log

for errors. Last 20 lines:

Making Documentation/out-/nix/store/d0hciavqzqrhhyjwzjr34f5cn47zwdh0-lilypond-2.24.4/snippets/keyboards.itely 
Command: /build/source/out/bin/lilypond    --verbose    /build/source/ly/generate-documentation.ly
```

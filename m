From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remnote: 1.12.64 -> 1.13.0
Date: Mon, 27 Nov 2023 08:21:11 +0000
Message-ID: <269642.c1827344667@nixpkgs.nixlore.dev>
In-Reply-To: <269642@nixpkgs.nixlore.dev>
References: <269642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269642#issuecomment-1827344667
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/j12r9nl5kkqj7wc8nbdn28a6j6r9xi57-RemNote-1.13.0.AppImage.drv':
>          specified: sha256-zBMUq5qUBgAf7gLpM3eLvOhz0BZHuKHSdeTnPQWtVt0=
>             got:    sha256-ovM7MnRqzy/mgz+h87hqIuvquODIfmxjdJG1NZYobbk=
> ```

Oops. Seems they changed the binary for that version. Have amended the hash.

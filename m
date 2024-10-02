From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: `ftplib` not reproducible
Date: Wed, 02 Oct 2024 19:18:25 +0000
Message-ID: <345329.c2389503648@nixpkgs.nixlore.dev>
In-Reply-To: <345329@nixpkgs.nixlore.dev>
References: <345329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345329#issuecomment-2389503648
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at the `pyc` files with `pydisasm` from `xdis` - at first glance it looks like there's no 'actual' differences to the bytecode, only differences in address offsets?

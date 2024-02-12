From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide OVMF files for secure boot
Date: Mon, 12 Feb 2024 20:02:14 +0000
Message-ID: <288184.c1939469298@nixpkgs.nixlore.dev>
In-Reply-To: <288184@nixpkgs.nixlore.dev>
References: <288184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288184#issuecomment-1939469298
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AshleyYakeley That PR uses Debian’s script (and logic) to create the `*4M.ms.fd` files, I don’t remember now what the `.secboot` variants are but can probably add them if needed.

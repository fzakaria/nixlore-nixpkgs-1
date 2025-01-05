From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: fix aarch64 build
Date: Sun, 05 Jan 2025 10:13:56 +0000
Message-ID: <370181.c2571573785@nixpkgs.nixlore.dev>
In-Reply-To: <370181@nixpkgs.nixlore.dev>
References: <370181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370181#issuecomment-2571573785
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this working? over for libspf2 I had to use `-Wno-error=implicit-function-declaration`

It demotes it to a warning instead of an error.

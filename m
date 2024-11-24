From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gphoto2: Include upstream type cast fix as patch
Date: Sun, 24 Nov 2024 03:05:53 +0000
Message-ID: <358431.c2495773078@nixpkgs.nixlore.dev>
In-Reply-To: <358431@nixpkgs.nixlore.dev>
References: <358431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358431#issuecomment-2495773078
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this fix doesn't look correct. `pthread_t` are 64 bits on linux and the upper 32 bits are used.

tho looking again the problematic code is not  with the patch but the surrounding code which expects a `pthread_t` to be 32 bits.

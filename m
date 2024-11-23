From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gphoto2: Include upstream type cast fix as patch
Date: Sat, 23 Nov 2024 14:43:35 +0000
Message-ID: <358431.c2495501426@nixpkgs.nixlore.dev>
In-Reply-To: <358431@nixpkgs.nixlore.dev>
References: <358431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358431#issuecomment-2495501426
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fix doesn't look correct. `pthread_t` are 64 bits on linux and the upper 32 bits are used.

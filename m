From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fix build for aarch64-darwin
Date: Mon, 12 Feb 2024 16:11:36 +0000
Message-ID: <279185.c1939015960@nixpkgs.nixlore.dev>
In-Reply-To: <279185@nixpkgs.nixlore.dev>
References: <279185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279185#issuecomment-1939015960
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pitkling No, it wasn't! I'm on aarch64-darwin so I wasn't sure if it was a cross problem or not, thanks for confirming that it's an issue on x86_64.

I was getting an error about `no matching function for call to 'min'`.

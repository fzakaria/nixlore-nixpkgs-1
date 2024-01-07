From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fix build for aarch64-darwin
Date: Sun, 07 Jan 2024 02:44:30 +0000
Message-ID: <279185.c1879920192@nixpkgs.nixlore.dev>
In-Reply-To: <279185@nixpkgs.nixlore.dev>
References: <279185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279185#issuecomment-1879920192
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that checks can be reenabled by adding neovim to the check dependencies.

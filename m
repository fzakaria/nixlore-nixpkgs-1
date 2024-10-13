From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rosetta: Support AOT caching
Date: Sun, 13 Oct 2024 16:33:56 +0000
Message-ID: <330829.c2409042844@nixpkgs.nixlore.dev>
In-Reply-To: <330829@nixpkgs.nixlore.dev>
References: <330829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330829#issuecomment-2409042844
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I can confirm your findings. I am using the following module in my config with Parallels as the hypervisor:

https://gist.github.com/stv0g/f8d472d6d4df453057fe597cc78abf90

Note the different socket path which has the Parallels specific prefix (`prl`).

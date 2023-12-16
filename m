From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: 2.1.0 -> 3.1.0
Date: Sat, 16 Dec 2023 22:42:08 +0000
Message-ID: <274079.c1858948532@nixpkgs.nixlore.dev>
In-Reply-To: <274079@nixpkgs.nixlore.dev>
References: <274079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274079#issuecomment-1858948532
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash is deterministic (`sha256-zujXURpIcw7IOw63AW167h6cywYXydhHZMzA2apGZAs=`) and the expression still works. So I guess setting `outputHash` conditionally suffices, like the following:

https://github.com/NixOS/nixpkgs/blob/ffb71fa3d63ddbbd4f84ca4aa03eabae9061a415/pkgs/applications/networking/instant-messengers/signald/default.nix#L80-L83

For other Hydra platforms, the hashes can be found in the ofborg logs.

From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo7: 7.1 -> 7.1.1
Date: Tue, 10 Sep 2024 20:37:09 +0000
Message-ID: <340523.c2341966309@nixpkgs.nixlore.dev>
In-Reply-To: <340523@nixpkgs.nixlore.dev>
References: <340523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340523#issuecomment-2341966309
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mirkolenz Maybe you could try and just build texinfo7 as @emilazy suggested by runing `nix build -o result-texinfo7 github:NixOS/nixpkgs/pull/340523/merge#texinfo7`
and then verifying that `./result-texinfo7/bin/texi2any --version` contains 7.1.1

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules should not set environment variables to executable names available in $PATH
Date: Thu, 16 May 2024 07:48:15 +0000
Message-ID: <311207.c2114303644@nixpkgs.nixlore.dev>
In-Reply-To: <311207@nixpkgs.nixlore.dev>
References: <311207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311207#issuecomment-2114303644
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> environement variables could contain outdated store path (or even non existing store paths after nix-collect-garbage --delete-old)

Are you sure?  My experiment shows that `nix-collect-garbage` keeps all store paths referenced by environment variables.

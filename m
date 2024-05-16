From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules should not set environment variables to executable names available in $PATH
Date: Thu, 16 May 2024 13:29:46 +0000
Message-ID: <311207.c2115253620@nixpkgs.nixlore.dev>
In-Reply-To: <311207@nixpkgs.nixlore.dev>
References: <311207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311207#issuecomment-2115253620
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > environement variables could contain outdated store path (or even non existing store paths after nix-collect-garbage --delete-old)
> 
> Are you sure? My experiment shows that `nix-collect-garbage` keeps all store paths referenced by environment variables.

my bad, this was my bad assumption on how nix behaves.

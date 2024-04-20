From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dub-to-nix: fails to build lockfile with `git+https://...` dependencies
Date: Sat, 20 Apr 2024 08:24:50 +0000
Message-ID: <305440.c2067601970@nixpkgs.nixlore.dev>
In-Reply-To: <305440@nixpkgs.nixlore.dev>
References: <305440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305440#issuecomment-2067601970
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this bug, I'll try to extend the lockfile logic later today, (the current one is pretty primitive, as you might have seen)

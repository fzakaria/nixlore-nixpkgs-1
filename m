From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jedit: 5.2.0 -> 5.6.0-unstable-2023-11-19, adopt and rewrite
Date: Mon, 22 Apr 2024 22:11:42 +0000
Message-ID: <297255.c2071037830@nixpkgs.nixlore.dev>
In-Reply-To: <297255@nixpkgs.nixlore.dev>
References: <297255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297255#issuecomment-2071037830
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `IVY_HOME` needs to be set instead
https://github.com/NixOS/nixpkgs/blob/7a26ee781d45ed145f8419f51ca34bc38599830e/pkgs/tools/system/sleuthkit/default.nix#L36-L53

I'll try that next if this doesn't work.

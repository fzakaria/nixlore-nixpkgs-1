From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Sun, 21 Jan 2024 15:42:33 +0000
Message-ID: <278343.c1902674782@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#issuecomment-1902674782
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You do not like to use git?
> 
> Besides, I believe we should ignore the upstream's advice and build it from git repo.

I tried to switch to `fetchFromGitHub` but in that case I need to insert more lines in the file to build the software. If we retrieve the source by `fetchurl` as is, it builds automatically the program without adding more lines and we can keep the .nix file more compact.

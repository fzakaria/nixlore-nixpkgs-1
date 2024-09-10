From: "venikx" <venikx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] excalidraw_export: init at v1.1.0
Date: Tue, 10 Sep 2024 19:56:15 +0000
Message-ID: <341078.c2341900503@nixpkgs.nixlore.dev>
In-Reply-To: <341078@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078#issuecomment-2341900503
X-GitHub-Login: venikx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't sure which way I should provide this package `buildNpmPackage` or via the `node2nix` helper. I saw from the commits that some packages are being dropped, and newer ones are added via `buildNpmPackage` (for example: https://github.com/NixOS/nixpkgs/pull/309100). Is there a preference to using `buildNpmPackage`? If yes, I have no issue converting this. 

I also noticed that the script I had to run updated all the packages, as they were outdated. Should I perhaps separate these two concerns in different PR's (updating the existing packages (1), then adding the new package (2))?

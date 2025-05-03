From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 2.156 -> 2.173
Date: Sat, 03 May 2025 08:44:24 +0000
Message-ID: <402566.c2848524447@nixpkgs.nixlore.dev>
In-Reply-To: <402566@nixpkgs.nixlore.dev>
References: <402566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402566#issuecomment-2848524447
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've managed to fix the updatescript: nix-update only updates the version and hash, but I added a step after to generate a new lockfile too.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: add meta.platforms
Date: Thu, 13 Mar 2025 15:30:01 +0000
Message-ID: <389261.c2721670446@nixpkgs.nixlore.dev>
In-Reply-To: <389261@nixpkgs.nixlore.dev>
References: <389261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389261#issuecomment-2721670446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good catch!

There is a switch here https://github.com/NixOS/nixpkgs/blob/06ee3de86432fc7bbde9a083c6c142e43b1c81fe/pkgs/top-level/java-packages.nix#L33-L65 which maybe doesn't work correctly.

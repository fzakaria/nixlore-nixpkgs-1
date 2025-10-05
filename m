From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.7.0 -> 6.10.1
Date: Sun, 05 Oct 2025 02:50:28 +0000
Message-ID: <420364.rc2404247289@nixpkgs.nixlore.dev>
In-Reply-To: <420364.patch.0cb7224dc0d2@nixpkgs.nixlore.dev>
References: <420364@nixpkgs.nixlore.dev> <420364.patch.0cb7224dc0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420364#discussion_r2404247289
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix

Please also add `meta.mainProgram = "prisma"`. Thank you!

From: "Thao-Tran" <Thao-Tran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lerna: repackage with buildNpmPackage
Date: Sat, 15 Feb 2025 19:08:06 +0000
Message-ID: <381617.rc1957175933@nixpkgs.nixlore.dev>
In-Reply-To: <381617.patch.634383be8aa9@nixpkgs.nixlore.dev>
References: <381617@nixpkgs.nixlore.dev> <381617.patch.634383be8aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381617#discussion_r1957175933
X-GitHub-Login: Thao-Tran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lerna/package-lock.v6.json b/pkgs/development/tools/lerna/package-lock.v6.json

Unfortunately needed to include the package-lock files because the one to the GitHub repo isn't compatible with cached installs.

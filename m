From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: disable two broken tests
Date: Sun, 11 May 2025 10:44:27 +0000
Message-ID: <403974.c2869681658@nixpkgs.nixlore.dev>
In-Reply-To: <403974@nixpkgs.nixlore.dev>
References: <403974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403974#issuecomment-2869681658
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the PR is in master (sorry for the confusion), but these changes were overriden by https://github.com/NixOS/nixpkgs/commit/a949c18fd5ece60a02a8ab7aaf395c0ac394a291 (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/nodejs.nix#L413-L419).

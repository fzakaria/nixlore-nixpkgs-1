From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Wed, 09 Apr 2025 04:59:58 +0000
Message-ID: <397213.c2788284027@nixpkgs.nixlore.dev>
In-Reply-To: <397213@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#issuecomment-2788284027
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are failing because of `python3Packages.callPackage` in top-level. Try migrating the package to the [`by-name`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) scheme and remove the top-level entry altogether.

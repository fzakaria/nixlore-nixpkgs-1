From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jasp-desktop: 0.18.2 -> 0.18.3
Date: Thu, 18 Jan 2024 00:46:52 +0000
Message-ID: <281033.c1897566915@nixpkgs.nixlore.dev>
In-Reply-To: <281033@nixpkgs.nixlore.dev>
References: <281033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281033#issuecomment-1897566915
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like BSTS was bumped today, can you try just overriding with the new 0.9.10 tarball? Or just change the `cran-packages.nix` file.

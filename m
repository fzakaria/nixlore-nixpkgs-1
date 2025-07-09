From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Wed, 09 Jul 2025 18:44:04 +0000
Message-ID: <420393.c3053643614@nixpkgs.nixlore.dev>
In-Reply-To: <420393@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#issuecomment-3053643614
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this new package shadows the sqlite-vec from top-level pkgs. To pass this package in argument you bind it to sqlite-vec-c. It looks like python3.pkgs.txtai has the same problem and you should apply the same process to it.

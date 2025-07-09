From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Wed, 09 Jul 2025 22:48:42 +0000
Message-ID: <420393.c3054342542@nixpkgs.nixlore.dev>
In-Reply-To: <420393@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#issuecomment-3054342542
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this new package shadows the sqlite-vec from top-level pkgs. To pass this package in argument you bind it to sqlite-vec-c. It looks like python3.pkgs.txtai has the same problem and you should apply the same process to it.

Done.

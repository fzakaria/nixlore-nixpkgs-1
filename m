From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-plugin-pijul: 0.1.5 -> 0.1.6
Date: Mon, 02 Dec 2024 20:54:12 +0000
Message-ID: <360578.c2512807587@nixpkgs.nixlore.dev>
In-Reply-To: <360578@nixpkgs.nixlore.dev>
References: <360578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360578#issuecomment-2512807587
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Error: Cannot get path of un-named identity"? That's a Pijul bug unfortunately, reported half a year ago and hasn't been fixed since: https://nest.pijul.com/pijul/pijul/discussions/953

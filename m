From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 18:39:12 +0000
Message-ID: <388749.c2711499390@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711499390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you remove the -i from sed it writes the change to stdout, effectively doing nothing.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Sat, 13 Apr 2024 10:39:29 +0000
Message-ID: <303764.r1999225162@nixpkgs.nixlore.dev>
In-Reply-To: <303764@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#pullrequestreview-1999225162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using rust for such a simple comparison is overkill. We can easily check this in 5 lines of bash if the kernel booted is different from the latest generation. Also systemd could also be re-execed.

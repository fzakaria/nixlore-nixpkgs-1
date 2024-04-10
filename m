From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changelog-d: fix build
Date: Wed, 10 Apr 2024 10:49:35 +0000
Message-ID: <302917.c2047199399@nixpkgs.nixlore.dev>
In-Reply-To: <302917@nixpkgs.nixlore.dev>
References: <302917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302917#issuecomment-2047199399
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating it also fixes the problem.

This works:
```bash
nix-shell ./maintainers/scripts/update.nix --argstr package changelog-d
```

so I wonder why it wasn't auto updated.

RFC 140 doesn't affect automatic updates, right? This update script does change a file outside the `by-name` directory.

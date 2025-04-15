From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 6.3.0 -> 6.5.0
Date: Tue, 15 Apr 2025 09:14:08 +0000
Message-ID: <398270.c2804381267@nixpkgs.nixlore.dev>
In-Reply-To: <398270@nixpkgs.nixlore.dev>
References: <398270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398270#issuecomment-2804381267
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`documenso` fails to build for an unrelated reason and should be ignored:

```
ERROR: noBrokenSymlinks: the symlink /nix/store/dpxx6gsgjhdp2jblfwjp5inbn41iysqz-documenso-0.9/nod>
ERROR: noBrokenSymlinks: the symlink /nix/store/dpxx6gsgjhdp2jblfwjp5inbn41iysqz-documenso-0.9/nod>
ERROR: noBrokenSymlinks: the symlink /nix/store/dpxx6gsgjhdp2jblfwjp5inbn41iysqz-documenso-0.9/nod>
ERROR: noBrokenSymlinks: the symlink /nix/store/dpxx6gsgjhdp2jblfwjp5inbn41iysqz-documenso-0.9/nod>
ERROR: noBrokenSymlinks: the symlink /nix/store/dpxx6gsgjhdp2jblfwjp5inbn41iysqz-documenso-0.9/nod>
ERROR: noBrokenSymlinks: the symlink /nix/store/dpxx6gsgjhdp2jblfwjp5inbn41iysqz-documenso-0.9/nod>
ERROR: noBrokenSymlinks: the symlink /nix/store/dpxx6gsgjhdp2jblfwjp5inbn41iysqz-documenso-0.9/nod>
ERROR: noBrokenSymlinks: found 7 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

The same failure is present on `master`.

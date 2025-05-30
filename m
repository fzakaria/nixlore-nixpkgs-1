From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite: add updateScript, burpsuite: 2025.4.2 -> 2025.5.1
Date: Fri, 30 May 2025 06:55:39 +0000
Message-ID: <412127.r2880352851@nixpkgs.nixlore.dev>
In-Reply-To: <412127@nixpkgs.nixlore.dev>
References: <412127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412127#pullrequestreview-2880352851
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script seems to have a small issue:

```bash
$ nix-shell maintainers/scripts/update.nix --argstr path burpsuite
[...]
Going to be running update for following packages:
 - burpsuite-2025.4.2

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - burpsuite-2025.4.2: UPDATING ...
 - burpsuite-2025.4.2: ERROR

--- SHOWING ERROR LOG FOR burpsuite-2025.4.2 ----------------------

sed: can't read package.nix: No such file or directory


--- SHOWING ERROR LOG FOR burpsuite-2025.4.2 ----------------------
The update script for burpsuite-2025.4.2 failed with exit code 2
``

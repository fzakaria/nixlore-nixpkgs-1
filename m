From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] code-cursor: fix updateScript
Date: Sun, 23 Mar 2025 16:10:30 +0000
Message-ID: <392431.c2746291523@nixpkgs.nixlore.dev>
In-Reply-To: <392431@nixpkgs.nixlore.dev>
References: <392431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392431#issuecomment-2746291523
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a draft because running the script (`nix-shell maintainers/scripts/update.nix --argstr package code-cursor`) fails with this non-error message:

```
Going to be running update for following packages:
 - cursor-0.45.14

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - cursor-0.45.14: UPDATING ...
 - cursor-0.45.14: ERROR

--- SHOWING ERROR LOG FOR cursor-0.45.14 ----------------------



--- SHOWING ERROR LOG FOR cursor-0.45.14 ----------------------
The update script for cursor-0.45.14 failed with exit code 1
```

I'm unsure as to how even debug this, would love any pointers.

Once the script works, I'll follow up with an update of cursor.

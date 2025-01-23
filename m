From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: init
Date: Thu, 23 Jan 2025 13:00:46 +0000
Message-ID: <376100.c2609751491@nixpkgs.nixlore.dev>
In-Reply-To: <376100@nixpkgs.nixlore.dev>
References: <376100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376100#issuecomment-2609751491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` but it determined that the impacted packages are:

```
--------- Impacted packages on 'x86_64-linux' ---------
1 package added:
netbox_4_2 (init at 4.2.2)

1778 packages updated:
acpi-call [snip] zfs-kernel
```

Some builds for 'updated' packages fail, which doesn't seem related to this PR. Close to all of the updated packages, e.g., zfs-kernel, rust-out-of-tree-module, also seem very unrelated.

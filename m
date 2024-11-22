From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nixos/netbox: clear old static files on upgrade
Date: Fri, 22 Nov 2024 11:03:29 +0000
Message-ID: <358101.r2454153656@nixpkgs.nixlore.dev>
In-Reply-To: <358101@nixpkgs.nixlore.dev>
References: <358101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358101#pullrequestreview-2454153656
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by manually running the netbox-upgrade test, and checking that the web UI is working

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358101`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

Reviewed-by: minijackson <minijackson@users.noreply.github.com>

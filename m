From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiodbc: disable libodbc
Date: Thu, 13 Feb 2025 14:30:04 +0000
Message-ID: <381767.c2656771404@nixpkgs.nixlore.dev>
In-Reply-To: <381767@nixpkgs.nixlore.dev>
References: <381767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381767#issuecomment-2656771404
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381767`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- irods
- irods-icommands

  :white_check_mark: 4 packages built:

- libiodbc
- mysql-workbench
- saga
- sagittarius-scheme

* irods is [broken in master](https://hydra.nixos.org/job/nixpkgs/trunk/irods.x86_64-linux/all)
* irods-icommands is [broken in master](https://hydra.nixos.org/job/nixpkgs/trunk/irods-icommands.x86_64-linux/all)

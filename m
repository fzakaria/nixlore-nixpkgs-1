From: "purpole" <purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccmhunter: 1.0.6-unstable-2024-10-30 -> 1.0.8
Date: Wed, 12 Mar 2025 17:49:28 +0000
Message-ID: <389297.c2718663792@nixpkgs.nixlore.dev>
In-Reply-To: <389297@nixpkgs.nixlore.dev>
References: <389297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389297#issuecomment-2718663792
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package binary works properly:

```
[david@nixos:~]$ /nix/store/kysnz0gs0h7gm58mc5lxmyqby6wdjjk9-sccmhunter-1.0.8/bin/sccmhunter.py --help
SCCMHunter v1.0.8 by @unsigned_sh0rt
                                                                                                         
 Usage: sccmhunter [OPTIONS] COMMAND [ARGS]...                                                           
                                                                                                         
╭─ Options ─────────────────────────────────────────────────────────────────────────────────────────────╮
│ --help  -h        Show this message and exit.                                                         │
╰───────────────────────────────────────────────────────────────────────────────────────────────────────╯
╭─ Commands ────────────────────────────────────────────────────────────────────────────────────────────╮
│ find    Enumerate LDAP for SCCM assets.                                                               │
│ http    Abuse client enrollment.                                                                      │
│ mssql   MSSQL relay abuse.                                                                            │
│ smb     Profile and Enumerate SMB shares of discovered SCCM servers.                                  │
│ show    Show and/or recon table results.                                                              │
│ admin   Run administrative commands through the AdminService API.                                     │
│ dpapi   Extract SCCM secrets from DPAPI encrypted blobs, requires Local Administrator privileges.     │
╰───────────────────────────────────────────────────────────────────────────────────────────────────────╯
```

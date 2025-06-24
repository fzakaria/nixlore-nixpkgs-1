From: "purpole" <purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccmhunter: 1.0.9 -> 1.0.10
Date: Tue, 24 Jun 2025 18:16:50 +0000
Message-ID: <419644.c3001450464@nixpkgs.nixlore.dev>
In-Reply-To: <419644@nixpkgs.nixlore.dev>
References: <419644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419644#issuecomment-3001450464
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sccmhunter` looks good:

```sh
[david@nixos:~/Documents/nixpkgs]$ /nix/store/mplwd4zw486fbq8917lrg1vv7qwdbhig-sccmhunter-1.0.10/bin/sccmhunter.py 
SCCMHunter v1.0.10 by @unsigned_sh0rt
                                                                                                                                  
 Usage: sccmhunter [OPTIONS] COMMAND [ARGS]...                                                                                    
                                                                                                                                  
╭─ Options ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ --help  -h        Show this message and exit.                                                                                  │
╰────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
╭─ Commands ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ find    Enumerate LDAP for SCCM assets.                                                                                        │
│ http    Abuse client enrollment.                                                                                               │
│ mssql   MSSQL relay abuse.                                                                                                     │
│ smb     Profile and Enumerate SMB shares of discovered SCCM servers.                                                           │
│ show    Show and/or recon table results.                                                                                       │
│ admin   Run administrative commands through the AdminService API.                                                              │
│ dpapi   Extract SCCM secrets from DPAPI encrypted blobs, requires Local Administrator privileges.                              │
╰────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯


[david@nixos:~/Documents/nixpkgs]$ /nix/store/mplwd4zw486fbq8917lrg1vv7qwdbhig-sccmhunter-1.0.10/bin/sccmhunter.py admin
SCCMHunter v1.0.10 by @unsigned_sh0rt
                                                                                                                                  
 Usage: sccmhunter admin [OPTIONS] COMMAND [ARGS]...                                                                              
                                                                                                                                  
 Run administrative commands through the AdminService API.                                                                        
                                                                                                                                  
╭─ Options ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ *          -u          TEXT  Username [default: None] [required]                                                               │
│ *          -p          TEXT  Password or NTLM hash. (LM:NT) [default: None] [required]                                         │
│ *          -ip         TEXT  IP address or hostname of site server [default: None] [required]                                  │
│            -debug            Enable Verbose Logging                                                                            │
│            -au         TEXT  Optional script approval username [default: None]                                                 │
│            -ap         TEXT  Optional script approval password [default: None]                                                 │
│    --help  -h                Show this message and exit.                                                                       │
╰────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯

```

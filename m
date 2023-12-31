From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Sun, 31 Dec 2023 14:00:18 +0000
Message-ID: <277620.c1872955564@nixpkgs.nixlore.dev>
In-Reply-To: <277620@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#issuecomment-1872955564
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enableSSHAgentAuth` in https://github.com/NixOS/nixpkgs/blob/c507c0fdd79d8892f20604d9e02dbb997c0c45fc/nixos/modules/security/pam.nix#L657 and https://github.com/NixOS/nixpkgs/blob/c507c0fdd79d8892f20604d9e02dbb997c0c45fc/nixos/modules/security/pam.nix#L946 should be renamed to `sshAgentAuth.enable`, otherwise it will trigger warning from `mkRenamedOptionModule` .

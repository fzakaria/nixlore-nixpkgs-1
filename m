From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot remove_old_entries ... No such file or directory boot.json
Date: Sat, 18 Nov 2023 17:26:34 +0000
Message-ID: <268313.c1817576710@nixpkgs.nixlore.dev>
In-Reply-To: <268313@nixpkgs.nixlore.dev>
References: <268313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268313#issuecomment-1817576710
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.05"; the build completes without hitting this systemd-boot issue 

       - system: `"x86_64-linux"`
       - host os: `Linux 6.1.62, NixOS, 23.05 (Stoat), 23.05.20231116.9fb1225`
       - multi-user?: `yes`
       - sandbox: `yes`
       - version: `nix-env (Nix) 2.13.6`
       - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

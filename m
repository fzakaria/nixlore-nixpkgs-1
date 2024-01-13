From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sat, 13 Jan 2024 22:54:50 +0000
Message-ID: <273807.c1890787933@nixpkgs.nixlore.dev>
In-Reply-To: <273807@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#issuecomment-1890787933
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I ran the nixos test locally, it is not a CI blip: `unit "kadmind.service" reached state "failed"`
Lines of interest(?):

```
vm-test-run-kerberos_server-heimdal> machine # [   13.480527] (kadmind)[647]: kadmind.service: Failed at step EXEC spawning /nix/store/asdr1k3r6p2jky4cian18vjgd42kx0ra-heimdal-7.8.0-unstable-2023-11-29/kadmind: No such file or directory
...
vm-test-run-kerberos_server-heimdal> machine # [   13.500762] (kdc)[649]: kdc.service: Failed at step EXEC spawning /nix/store/asdr1k3r6p2jky4cian18vjgd42kx0ra-heimdal-7.8.0-unstable-2023-11-29/heimdal/kdc: No such file or directory
```

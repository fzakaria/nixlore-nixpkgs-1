From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: check validity of config file
Date: Fri, 09 Feb 2024 06:14:16 +0000
Message-ID: <287299.c1935389315@nixpkgs.nixlore.dev>
In-Reply-To: <287299@nixpkgs.nixlore.dev>
References: <287299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287299#issuecomment-1935389315
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/jmwmdfwp4hyg48fli78ifc33b506dkbx-unbound-checkconf.drv' failed with exit code 1;
       last 2 log lines:
       > unbound.conf:14: error: cannot open include file '/etc/unbound/extra*.conf': No such file or directory
       > read unbound.conf failed: 1 errors in configuration file
       For full logs, run 'nix log /nix/store/jmwmdfwp4hyg48fli78ifc33b506dkbx-unbound-checkconf.drv'.
```

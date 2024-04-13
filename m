From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coolercontrol.*: 1.1.1 -> 1.2.2
Date: Sat, 13 Apr 2024 12:07:33 +0000
Message-ID: <300711.c2053627919@nixpkgs.nixlore.dev>
In-Reply-To: <300711@nixpkgs.nixlore.dev>
References: <300711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300711#issuecomment-2053627919
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on ofborg, and works locally. I don't use Nvidia hardware on Linux, so I can only test the option insofar that:

- enabling the option manually causes nvidia driver & tools to be built
- the necessary paths are now in the service's overrides:
  ```
  Environment="PATH=/nix/store/y2vzxvhy6lmzn290r4yray2rdsk76cq1-nvidia-x11-545.29.02-6.6.10-bin/bin:/nix/store/678lpd6jbbrzhqnisynjzjmxblaq8nn3-nvidia-settings-545.29.02/bin:[...]
  ```
- at runtime I get as far as in the issue - a communication error with nvidia-smi, likely because I'm not running Nvidia

LGTM.

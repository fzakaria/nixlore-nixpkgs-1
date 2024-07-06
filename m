From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Sat, 06 Jul 2024 04:14:51 +0000
Message-ID: <321649.r2161379190@nixpkgs.nixlore.dev>
In-Reply-To: <321649@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#pullrequestreview-2161379190
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` is fine, and built the NixOS manual with 

```bash
nix build github:nixos/nixpkgs/refs/pull/321649/merge#htmlDocs.nixosManual.x86_64-linux --print-out-paths
```

![image](https://github.com/NixOS/nixpkgs/assets/50095635/7971131c-42ce-4c8e-9f62-7fc511820699)

Let's delay this no longer and merge this when eval passes.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>

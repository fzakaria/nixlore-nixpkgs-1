From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpredict-unstable: 2.4.0-unstable-2024-09-17 -> 2.2.1-unstable-2024-09-17
Date: Fri, 30 May 2025 05:09:47 +0000
Message-ID: <411868.c2921247811@nixpkgs.nixlore.dev>
In-Reply-To: <411868@nixpkgs.nixlore.dev>
References: <411868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411868#issuecomment-2921247811
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-vet nixpkgs-vet seems to be failing to build itself/has an issue with a nix profile:

```
building '/nix/store/1sm6871f3k4j7malkz491bhg0q79162y-nixpkgs-vet.drv'...
error: creating symlink '/build/.local/share/nix/root/nix/var/nix/gcroots/profiles' -> '/build/.local/share/nix/root/nix/var/nix/profiles': File exists
- Nix evaluation failed for some package in `pkgs/by-name`, see error above
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
error: builder for '/nix/store/1sm6871f3k4j7malkz491bhg0q79162y-nixpkgs-vet.drv' failed with exit code 1;
       last 3 log lines:
       > error: creating symlink '/build/.local/share/nix/root/nix/var/nix/gcroots/profiles' -> '/build/.local/share/nix/root/nix/var/nix/profiles': File exists
       > - Nix evaluation failed for some package in `pkgs/by-name`, see error above
       > This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
       For full logs, run:
         nix log /nix/store/1sm6871f3k4j7malkz491bhg0q79162y-nixpkgs-vet.drv
To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
If you're having trouble, ping @NixOS/nixpkgs-vet
Error: Process completed with exit code 1.
```

From: "robole" <robole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vscodium` package in 23.11 channel is no longer updating to recent major versions
Date: Mon, 25 Mar 2024 20:11:23 +0000
Message-ID: <299004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299004
X-GitHub-Login: robole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `vscodium` package in the 23.11 channel is currently at 1.84.2.23317. There have been 3 major versions releases of  [VSCodium](https://github.com/VSCodium/vscodium) since. The latest is [1.87.2.24072](https://github.com/VSCodium/vscodium/releases/tag/1.87.2.24072). 

Is there a reason that the 23.11 channel is not updating this package? The package in the unstable channel is up-to-date.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `codium` package. I installed via `nix-env -iA nixpkgs.vscodium`.
2. The output on command-line states version that is being installed e.g. "installing 'vscodium-1.85.0.23343'"
3. Run `codium --version` to check version. It was 1.85.0 in my case.

### Expected behavior
It is expected that the current version is 1.87.2.24072.  

### Additional context
-

### Notify maintainers

@Synthetica9 
@bobby285271 
@LudovicoPiero

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299004

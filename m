From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10-riscv64-linux on qemu
Date: Mon, 01 Apr 2024 15:11:31 +0000
Message-ID: <300550.c2029917814@nixpkgs.nixlore.dev>
In-Reply-To: <300550@nixpkgs.nixlore.dev>
References: <300550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300550#issuecomment-2029917814
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following command also builds for me.

```sh
nix build github:NixOS/nixpkgs/2726f127c15a4cc9810843b96cad73c7eb39e443#legacyPackages.riscv64-linux.diffutils
```

Relevant excerpt of the logs:

```
============================================================================
Testsuite summary for GNU diffutils 3.10
============================================================================
# TOTAL: 215
# PASS:  178
# SKIP:  37
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
```

Could you try running this in your build environment to see whether it's an issue with your emulator or build machine?

If it builds, could you improve the reproducing instructions you've given?

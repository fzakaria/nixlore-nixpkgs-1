From: "zoenglinghou" <zoenglinghou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan5's udev rule contains deprecated key "SYSFS"
Date: Thu, 15 May 2025 16:07:31 +0000
Message-ID: <332307.c2884363315@nixpkgs.nixlore.dev>
In-Reply-To: <332307@nixpkgs.nixlore.dev>
References: <332307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332307#issuecomment-2884363315
X-GitHub-Login: zoenglinghou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest `nixos-unstable`, the `udev` rules builder verifies the rules w/ `udevadm`, and it causes the build to fail
```
       > Checking that all programs called by absolute paths in udev rules exist... OK
       > Verifying udev rules using udevadm verify...
       > /nix/store/r04cgapxy0xhwjfbvmw7rxzvc5rm1yzn-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'.
       > /nix/store/r04cgapxy0xhwjfbvmw7rxzvc5rm1yzn-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules: udev rules check failed.
```

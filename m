From: "brotherdust" <brotherdust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Netdata: eBPF Support Hard-Coded to be Disabled?
Date: Tue, 21 Nov 2023 21:29:11 +0000
Message-ID: <269059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269059
X-GitHub-Login: brotherdust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius 

Thanks for all the work you do keeping this package up to date. Noticed that eBPF support is hard-coded to be disabled and that there's no option to enable it in the package. I'd like to make a PR to make this an option, but wanted to check with you first to see if there was a particular reason why it's this way.

Thank you kindly!

https://github.com/NixOS/nixpkgs/blob/e4ad989506ec7d71f7302cc3067abd82730a4beb/pkgs/tools/system/netdata/default.nix#L116

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269059

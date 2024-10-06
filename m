From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cpufrequtils
Date: Sun, 06 Oct 2024 05:13:10 +0000
Message-ID: <346792.c2395297688@nixpkgs.nixlore.dev>
In-Reply-To: <346792@nixpkgs.nixlore.dev>
References: <346792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346792#issuecomment-2395297688
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, if you'd like to check the hash of this file manually:
```
# wget -q http://ftp.be.debian.org/pub/linux/utils/kernel/cpufreq/cpufrequtils-008.tar.gz && nix-hash --type sha256 --flat --sri ./cpufrequtils-008.tar.gz  
sha256-Tp2c1etXPVtMgryyios2+cqOeAQ2vHix+QxASIhEWnY=
```

This is not the hash specified in
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/cpufrequtils/default.nix ; this will not / cannot work except by using cached files (you may have had a correct copy of cpufrequtils-008.tar.gz in your nix store already?)

From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Fri, 29 Nov 2024 11:36:52 +0000
Message-ID: <330685.c2507636789@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2507636789
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that I can remove https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2279718903 and, instead, add this in my NixOS 24.05:

```nix
{
  boot.kernelPackages = pkgs.linuxPackages_zen; # Optimized for desktop usage
}
```

This brings in a 6.10 kernel where sound and mic work fine in my ThinkPad P16s.

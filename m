From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
Date: Mon, 19 Aug 2024 06:56:54 +0000
Message-ID: <315103.c2295802368@nixpkgs.nixlore.dev>
In-Reply-To: <315103@nixpkgs.nixlore.dev>
References: <315103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315103#issuecomment-2295802368
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added the commit you sent me to flake inputs:

```
nixpkgs-oldkernel.url = "github:nixos/nixpkgs/7e8989a8f354c7dab23b89d0d39a997cfed55917";
```

but now
```
boot.kernelPackages = inputs.nixpkgs-oldkernel.linuxPackages_6_9;
```

returns
```
error: attribute 'linuxPackages_6_9' missing
```

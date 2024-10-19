From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.23.0 -> 0.23.1
Date: Sat, 19 Oct 2024 01:10:42 +0000
Message-ID: <306655.c2423422353@nixpkgs.nixlore.dev>
In-Reply-To: <306655@nixpkgs.nixlore.dev>
References: <306655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306655#issuecomment-2423422353
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version always coredump for me:
![image](https://github.com/user-attachments/assets/41715a21-d9dd-4af5-a372-c57f155d1860)

My config:

```nix
    services.sunshine.enable = true;
    services.sunshine.openFirewall = true;
    services.sunshine.autoStart = true;
    services.sunshine.package = (pkgs.sunshine.override { cudaSupport = true; });
```

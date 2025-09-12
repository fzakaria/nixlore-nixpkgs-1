From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba, kdePackages.kdenetwork-filesharing: wire up usershares
Date: Fri, 12 Sep 2025 14:34:31 +0000
Message-ID: <355031.c3285540689@nixpkgs.nixlore.dev>
In-Reply-To: <355031@nixpkgs.nixlore.dev>
References: <355031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355031#issuecomment-3285540689
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Am I missing something or this error back? I tried to do:
```
{ pkgs, config, ... }: {
  services.samba = {
    enable = true;
  };

  services.samba-wsdd = {
    enable = true;
    openFirewall = true;
  };

}
```
and I still get this same error in Dolphin:

https://github.com/user-attachments/assets/5fa2a46c-f8c3-4855-aacb-0070028ca862

Edit: I run b2485d56967598da068b5a6946dadda8bfcbcd37

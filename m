From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 14:18:16 +0000
Message-ID: <290122.c2007306830@nixpkgs.nixlore.dev>
In-Reply-To: <290122@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#issuecomment-2007306830
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this by doing `nix-build ./nixos/release.nix -A ova.x86_64-linux` and playing with the OVA:

| | Before | After |
| --- | --- | --- | 
| Clipboard | :heavy_check_mark: | :heavy_check_mark: |
| Display Resize | ❌ | :heavy_check_mark: |
| Seamless Mode | ❌ | :heavy_check_mark: |
| File Drag'n'Drop | ❌ | ❌ |

The drag'n'drop might be my setup, though. :shrug: 

FYI:

![image](https://github.com/NixOS/nixpkgs/assets/37907/4d937285-4734-4e4e-b826-c3d3b56951ec)

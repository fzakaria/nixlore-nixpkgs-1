From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
Date: Mon, 19 Aug 2024 06:23:46 +0000
Message-ID: <315103.c2295757912@nixpkgs.nixlore.dev>
In-Reply-To: <315103@nixpkgs.nixlore.dev>
References: <315103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315103#issuecomment-2295757912
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @highghlow are you sure it's the same issue? When did it start happening? Can you post some logs?

```
nixer@laptop:~ 
> uname -r                                                                     
6.9.12

nixer@laptop:~ 
> sudo dmesg | grep blue                                                       
[sudo] password for nixer: 
[   10.871550] bluetooth hci0: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1_2_hdr.bin failed with error -2
```

From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.incus (Version 6.1) -- Stopped virtual machines show 'ERROR'
Date: Tue, 14 May 2024 01:46:43 +0000
Message-ID: <311525.c2109122977@nixpkgs.nixlore.dev>
In-Reply-To: <311525@nixpkgs.nixlore.dev>
References: <311525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311525#issuecomment-2109122977
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does `incus info —-show-log <instance name>` show?

On 6.1:
```
incus info --show-log kasm
Error: stat /proc/0: no such file or directory
```
On 6.0 LTS:
```
incus info --show-log kasm
Name: kasm
Status: STOPPED
Type: virtual-machine
Architecture: x86_64
Created: 2024/05/14 10:35 JST
Last Used: 2024/05/14 10:37 JST

Log:
```

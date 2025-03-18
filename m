From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs: add darwin support
Date: Tue, 18 Mar 2025 17:45:50 +0000
Message-ID: <390502.c2734191694@nixpkgs.nixlore.dev>
In-Reply-To: <390502@nixpkgs.nixlore.dev>
References: <390502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390502#issuecomment-2734191694
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390502`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- hamrs

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- hamrs
```bash
7-Zip (z) 24.09 (x64) : Copyright (c) 1999-2024 Igor Pavlov : 2024-11-29
 64-bit locale=en_US.UTF-8 Threads:16 OPEN_MAX:1048576

Scanning the drive for archives:
1 file, 92784625 bytes (89 MiB)

Extracting archive: /nix/store/76vln3v0r9iqx9m6pvi3hjhcnjhhq51h-HAMRS-1.0.7-intel.dmg
--
Path = /nix/store/76vln3v0r9iqx9m6pvi3hjhcnjhhq51h-HAMRS-1.0.7-intel.dmg
Type = Dmg
Physical Size = 92784625
Method = Copy Zero2 ZLIB CRC
Blocks = 254
Cluster Size = 1048576
Comment =
{
unpack-size: 281991168
ID: d63fd94d92f54a1c977a578c9f2928f2
master-checksum: CRC: C8721235
pack-checksum: CRC: BAB287FC
pack-offset: 0
pack-length: 92761594
xml-offset: 92761594
xml-length: 22519
}
----
Path = 4.hfs
Size = 281952256
Packed Size = 92761195
Comment = disk image (Apple_HFS : 4)
Method = Copy Zero2 ZLIB CRC
Blocks = 247
Cluster Size = 1048576
Checksum = 97D971EC
ID = 4
--
Path = 4.hfs
Type = HFS
Physical Size = 281952256
Method = HFS+
Cluster Size = 4096
Free Space = 28803072
Created = 2024-03-25 06:36:36
Modified = 2024-03-25 11:36:40

ERROR: Dangerous link path was ignored : HAMRS 1.0.7/Applications : /Applications

Sub items Errors: 1

Archives with Errors: 1

Sub items Errors: 1
do not know how to unpack source archive /nix/store/76vln3v0r9iqx9m6pvi3hjhcnjhhq51h-HAMRS-1.0.7-intel.dmg
```

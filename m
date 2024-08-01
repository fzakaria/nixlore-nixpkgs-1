From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init v0.7.6
Date: Thu, 01 Aug 2024 17:53:00 +0000
Message-ID: <330918.c2263635387@nixpkgs.nixlore.dev>
In-Reply-To: <330918@nixpkgs.nixlore.dev>
References: <330918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330918#issuecomment-2263635387
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried on my M1 Mac and it fails... Here's the complete log:
```
this derivation will be built:
  /nix/store/8hbgzijgag9yws96hign55h59qgynl6l-waveterm-0.7.6.drv
building '/nix/store/8hbgzijgag9yws96hign55h59qgynl6l-waveterm-0.7.6.drv'...
Running phase: unpackPhase

7-Zip (z) 23.01 (arm64) : Copyright (c) 1999-2023 Igor Pavlov : 2023-06-20
 64-bit arm_v:8 locale=en_US.UTF-8 Threads:8 OPEN_MAX:1048576, ASM

Scanning the drive for archives:
1 file, 235140532 bytes (225 MiB)

Extracting archive: /nix/store/kvsb4dri9x3b8vrmrkd680nzgbm0ma8i-Wave-darwin-universal-0.7.6.dmg
         
4.apfs
WARNINGS:
There are data after the end of archive

--
Path = /nix/store/kvsb4dri9x3b8vrmrkd680nzgbm0ma8i-Wave-darwin-universal-0.7.6.dmg
Type = Dmg
Physical Size = 235140532
Method = Copy Zero2 ZLIB CRC
Blocks = 649
----
Path = 4.apfs
Size = 815717376
Packed Size = 235093621
Comment = disk image (Apple_APFS : 4)
Method = Copy Zero2 ZLIB CRC
--
Path = 4.apfs
Type = APFS
WARNINGS:
There are data after the end of archive
Physical Size = 815714304
Tail Size = 3072
Name = Wave 0.7.6-universal.apfs
ID = 9755c9ad66a643fba6ac7e965d8ac7b5
Cluster Size = 4096
Created = 2024-06-15 00:31:58.750708096
Modified = 2024-06-15 00:32:05.018548805
Comment = 
{
block_size: 4096
fs_index: 0
volume_name: Wave 0.7.6-universal
vol_uuid: 7df71ec31cc34922b74b896cd720229e
incompatible_features: CASE_INSENSITIVE
fs_alloc_count: 159677
num_files: 117
num_directories: 159
num_symlinks: 15
num_other_fsobjects: 0
Num_Attr_Streams: 331
num_snapshots: 0
total_blocks_alloced: 162313
total_blocks_freed: 2688
unmounted: 2024-06-15 00:32:05.018549680
last_modified: 2024-06-15 00:32:05.016064388
formatted_by: newfs_apfs (2236.120.10.0.1)
  timestamp: 2024-06-15 00:31:58.750708096
  last_xid: 2
modified_by[0]: apfs_kext (2236.120.10.0.1)
  timestamp: 2024-06-15 00:32:05.018548805
  last_xid: 9

}

Everything is Ok                                                            

Archives with Warnings: 1

Warnings: 1
Folders: 159
Files: 117
Alternate Streams: 331
Alternate Streams Size: 676552
Size:       652740992
Compressed: 235140532
chmod: cannot access 'Waveterm.app': No such file or directory
error: builder for '/nix/store/8hbgzijgag9yws96hign55h59qgynl6l-waveterm-0.7.6.drv' failed with exit code 1;
       last 10 log lines:
       > Archives with Warnings: 1
       >
       > Warnings: 1
       > Folders: 159
       > Files: 117
       > Alternate Streams: 331
       > Alternate Streams Size: 676552
       > Size:       652740992
       > Compressed: 235140532
       > chmod: cannot access 'Waveterm.app': No such file or directory
       For full logs, run 'nix log /nix/store/8hbgzijgag9yws96hign55h59qgynl6l-waveterm-0.7.6.drv'.
```

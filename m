From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: failed to get blkid info
Date: Sat, 10 May 2025 06:40:47 +0000
Message-ID: <404907.c2868519606@nixpkgs.nixlore.dev>
In-Reply-To: <404907@nixpkgs.nixlore.dev>
References: <404907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404907#issuecomment-2868519606
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the fdisk output

```
命令(输入 m 获取帮助)：i
分区号 (1,2, 默认  2): 2

         Device: /dev/vda2
          Start: 4096
            End: 503314431
        Sectors: 503310336
           Size: 240G
           Type: Linux 文件系统
      Type-UUID: 0FC63DAF-8483-4772-8E79-3D69D8477DE4
           UUID: 7B4BB58A-9E24-4623-9439-90BA3FAC1A2B
           Name: disk-vda-root
```

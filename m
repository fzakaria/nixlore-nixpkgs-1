From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: ERROR: Not a Btrfs subvolume. Does not create LUKS configuration
Date: Fri, 13 Sep 2024 05:17:46 +0000
Message-ID: <341481.c2348048997@nixpkgs.nixlore.dev>
In-Reply-To: <341481@nixpkgs.nixlore.dev>
References: <341481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341481#issuecomment-2348048997
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mounts of the properly configured system
```
[root@nixos:~]# mount | grep /dev/
devpts on /dev/pts type devpts (rw,nosuid,noexec,relatime,gid=3,mode=620,ptmxmode=666)
tmpfs on /dev/shm type tmpfs (rw,nosuid,nodev)
/dev/mapper/vg1-lv1 on /nix type btrfs (rw,relatime,space_cache=v2,subvolid=256,subvol=/nix)
/dev/mapper/vg1-lv1 on /nix/store type btrfs (ro,relatime,space_cache=v2,subvolid=256,subvol=/nix)
mqueue on /dev/mqueue type mqueue (rw,nosuid,nodev,noexec,relatime)
hugetlbfs on /dev/hugepages type hugetlbfs (rw,nosuid,nodev,relatime,pagesize=2M)
/dev/mapper/vg1-lv1 on /etc/nixos type btrfs (rw,relatime,space_cache=v2,subvolid=256,subvol=/nix)
/dev/sda2 on /boot type btrfs (rw,relatime,discard=async,space_cache=v2,subvolid=5,subvol=/)
```

From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sat, 28 Dec 2024 07:46:48 +0000
Message-ID: <368739.c2564252057@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564252057
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran these

```
sudo btrfs filesystem df /home
Data, single: total=56.01GiB, used=53.21GiB
System, DUP: total=8.00MiB, used=16.00KiB
Metadata, DUP: total=1.56GiB, used=620.66MiB
GlobalReserve, single: total=92.19MiB, used=0.00B
```

```
sudo btrfs device stats /home
[/dev/nvme0n1p10].write_io_errs    0
[/dev/nvme0n1p10].read_io_errs     0
[/dev/nvme0n1p10].flush_io_errs    0
[/dev/nvme0n1p10].corruption_errs  0
[/dev/nvme0n1p10].generation_errs  0
```

But no error seems to appear

From: "Necropaw" <Necropaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Thu, 10 Oct 2024 15:56:07 +0000
Message-ID: <302959.c2405498333@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#issuecomment-2405498333
X-GitHub-Login: Necropaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your understanding, as I am a NixOS noob with no previous NixOS experience. 

I got to the point, that I can run `ethercatctl start`. But this results in the error: 
```
/run/current-system/sw/bin/ethercatctl: line 108: /sbin/modprobe: No such file or directory
```

Looking at the `ethercatctl` script it is no wonder, as some execs are expected at the "default" locations:
```
LSMOD=/sbin/lsmod
MODPROBE=/sbin/modprobe
RMMOD=/sbin/rmmod
MODINFO=/sbin/modinfo
IP=/bin/ip
``` 

Any idea how this can be solved?

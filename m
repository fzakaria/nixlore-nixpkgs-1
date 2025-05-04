From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Waveforms
Date: Sun, 04 May 2025 18:48:05 +0000
Message-ID: <394237.c2849363042@nixpkgs.nixlore.dev>
In-Reply-To: <394237@nixpkgs.nixlore.dev>
References: <394237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394237#issuecomment-2849363042
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to patch paths in a shared object?

```
# Paths on Fedora that are found
openat(AT_FDCWD, "/home/cylon2p0/dwfpy/Config/EExplorerVmtr.hex", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/cylon2p0/dwfpy/share/digilent/waveforms/firmware//EExplorerVmtr.hex", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/cylon2p0/dwfpy/../share/digilent/waveforms/firmware//EExplorerVmtr.hex", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/cylon2p0/dwfpy/digilent/waveforms/firmware//EExplorerVmtr.hex", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/share/digilent/waveforms/firmware/EExplorerVmtr.hex", O_RDONLY) = 15
close(15)                               = 0
openat(AT_FDCWD, "/usr/share/digilent/waveforms/firmware/FtdiMaxRead.txt", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/digilent-adept.conf", O_RDONLY) = 15
access("/usr/bin/adept-bridge", F_OK)   = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/share/digilent/waveforms/firmware/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 17
```

@nicolas-goudry would you know as you also have insight into packaging binary tools?

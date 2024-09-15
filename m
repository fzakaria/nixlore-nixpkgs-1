From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris fails to start Steam
Date: Sun, 15 Sep 2024 23:59:56 +0000
Message-ID: <342090.c2351841700@nixpkgs.nixlore.dev>
In-Reply-To: <342090@nixpkgs.nixlore.dev>
References: <342090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342090#issuecomment-2351841700
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


It also happens with the system installed steam.
changing steam binary path to the system wide installed one:
```console
❯ lutris
2024-09-16 03:28:20,475: Starting Lutris 0.5.17
ERROR: [Loader Message] Code 0 : vkCreateInstance: Found no drivers!
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/./vulkaninfo.h:456:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
2024-09-16 03:28:20,653: ['vulkaninfo', '--summary'] command failed: Command '['vulkaninfo', '--summary']' returned non-zero exit status 1.
2024-09-16 03:28:20,653:  (1002:73bf 1eae:6701 amdgpu) Driver 24.2.2
2024-09-16 03:28:22,415: Runtime disabled by system configuration
2024-09-16 03:28:22,415: Accessing game config while runner wasn't given one.
2024-09-16 03:28:22,415: Accessing game config while runner wasn't given one.
lutris-wrapper: /etc/profiles/per-user/mk/bin/steam
Started initial process 282652 from /etc/profiles/per-user/mk/bin/steam
Start monitoring process.
bwrap: Can't find source path /etc/NIXOS: No such file or directory
Monitored process exited.
Initial process has exited (return code: 256)
All processes have quit
Exit with return code 256
```

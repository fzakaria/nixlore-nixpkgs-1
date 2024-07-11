From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.1
Date: Thu, 11 Jul 2024 11:19:19 +0000
Message-ID: <319880.c2222668948@nixpkgs.nixlore.dev>
In-Reply-To: <319880@nixpkgs.nixlore.dev>
References: <319880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319880#issuecomment-2222668948
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In wonder if we even expose the sysfs in the build sandbox.

```
ls: cannot access '/sys/devices/system/cpu': No such file or directory
```

No, it does not.

Please rebase and unvendor cpuinfo. Worst case we disable tests on aarch64-linux.

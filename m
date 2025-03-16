From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.85 -> 1.86.2
Date: Sun, 16 Mar 2025 17:57:44 +0000
Message-ID: <390441.r2688758503@nixpkgs.nixlore.dev>
In-Reply-To: <390441@nixpkgs.nixlore.dev>
References: <390441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390441#pullrequestreview-2688758503
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

--------- Report for 'x86_64-linux' ---------
1 package built:
koboldcpp

In addition I was able to open the UI, click around, and file system loading seemed to be working though I don't have any of the relevant models
```
$ ./results/koboldcpp-x86_64-linux/bin/koboldcpp
***
Welcome to KoboldCpp - Version 1.86.2
For command line arguments, please refer to --help
***
Unable to detect VRAM, please set layers manually.
Auto Selected Default Backend...

Exiting by user request.
```

Reviewed-by: haylinmoore <haylinmoore@users.noreply.github.com>

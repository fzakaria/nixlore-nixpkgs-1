From: "metalflow" <metalflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Tue, 13 Aug 2024 14:28:57 +0000
Message-ID: <332350.c2286401645@nixpkgs.nixlore.dev>
In-Reply-To: <332350@nixpkgs.nixlore.dev>
References: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2286401645
X-GitHub-Login: metalflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just bumping this thread to show that it is affecting me as well

```
2024/08/13 06:07:41 akmodsbuild: /tmp/akmodsbuild.9MgXSEUM/BUILD/nvidia-470xx-kmod-470.256.02/_kmod_build_6.10.3-100.fc39.x86_64/common/inc/nv-linux.h:666:51: warning: suggest braces around empty body in an ‘if’ statement [-Wempty-body]
2024/08/13 06:07:41 akmodsbuild:   666 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE);
2024/08/13 06:07:41 akmodsbuild:       |                                                   ^
2024/08/13 06:07:41 akmodsbuild: make[2]: *** [/usr/src/kernels/6.10.3-100.fc39.x86_64/Makefile:1946: /tmp/akmodsbuild.9MgXSEUM/BUILD/nvidia-470xx-kmod-470.256.02/_kmod_build_6.10.3-100.fc39.x86_64] Error 2
2024/08/13 06:07:41 akmodsbuild: make[1]: *** [Makefile:252: __sub-make] Error 2
2024/08/13 06:07:41 akmodsbuild: make[1]: Leaving directory '/usr/src/kernels/6.10.3-100.fc39.x86_64'
2024/08/13 06:07:41 akmodsbuild: make: *** [Makefile:80: modules] Error 2
2024/08/13 06:07:41 akmodsbuild: error: Bad exit status from /var/tmp/rpm-tmp.WvPRig (%build)
2024/08/13 06:07:41 akmodsbuild: 
2024/08/13 06:07:41 akmodsbuild: RPM build errors:
2024/08/13 06:07:41 akmodsbuild:     Bad exit status from /var/tmp/rpm-tmp.WvPRig (%build)
2024/08/13 06:07:41 akmodsbuild: 
2024/08/13 06:07:41 akmods: Building rpms failed; see /var/cache/akmods/nvidia-470xx/470.256.02-1-for-6.10.3-100.fc39.x86_64.failed.log for details
```

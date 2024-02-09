From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.47.0 -> 1.48.0
Date: Fri, 09 Feb 2024 09:08:08 +0000
Message-ID: <287226.c1935564202@nixpkgs.nixlore.dev>
In-Reply-To: <287226@nixpkgs.nixlore.dev>
References: <287226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287226#issuecomment-1935564202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test fails for me on x86_64 NixOS:
```
not ok 336 - thread_priority
# exit code 134
# Output from process `thread_priority`:
# Assertion failed in test/test-thread-priority.c on line 95: `priority == (0 - UV_THREAD_PRIORITY_LOWEST * 2)`
 (0 == 4)
```
(I picked this to `master` and also `staging-next-23.11`, same result)

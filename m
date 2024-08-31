From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp3: 3.7.0 -> 3.8.0
Date: Sat, 31 Aug 2024 21:07:33 +0000
Message-ID: <338400.c2323043408@nixpkgs.nixlore.dev>
In-Reply-To: <338400@nixpkgs.nixlore.dev>
References: <338400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338400#issuecomment-2323043408
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 12 x86_64:

```
source/winpr/libwinpr/utils/unwind/debug.c:107:26: error: incompatible integer to pointer conversion assigning to 'void *' from 'uintptr_t' (aka 'unsigned long') [-Wint-conversion]
                info->langSpecificData = _Unwind_GetLanguageSpecificData(context);
                                       ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

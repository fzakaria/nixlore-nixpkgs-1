From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Sun, 24 Mar 2024 03:00:28 +0000
Message-ID: <288691.c2016674873@nixpkgs.nixlore.dev>
In-Reply-To: <288691@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#issuecomment-2016674873
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:
I'm sorry for the extremely long wait. I got testing working somewhat well, but I have yet to write the docs. The most important libraries, such as chez-srfi, are tested successfully. However, there are still a bunch of build errors. Weird metadata merging stuff seems to be gone, but there are still problems with libraries that are not discovered during tests.

```txt
Total:  339
fails: 103
percent fail: 30 %
percent built: 69 %
meta: 3
module not found: 25
dependency failed: 57
other: 18
optimistic to fix: 46

Total snow: 234
fails: 61
percent fail: 26 %
percent built: 73 %
meta: 1
module not found: 18
dependency failed: 40
other: 2
optimistic to fix: 21
```

Happy screenshot:
![image](https://github.com/NixOS/nixpkgs/assets/40547702/4d754644-d05d-4189-9240-faafdff2ebae)

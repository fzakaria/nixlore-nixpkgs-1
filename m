From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Mon, 01 Jul 2024 03:39:06 +0000
Message-ID: <288691.c2199168138@nixpkgs.nixlore.dev>
In-Reply-To: <288691@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#issuecomment-2199168138
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved some stuff around and got this result:

```
Total:  339
fails: 57
percent fail: 16 %
percent built: 83 %
meta: 1
module not found: 6
dependency failed: 24
other: 26
optimistic to fix: 33

Total snow: 234
fails: 27
percent fail: 11 %
percent built: 88 %
meta: 0
module not found: 2
dependency failed: 16
other: 9
optimistic to fix: 11
```

and `akkuPackages.akku` seems to work
![image](https://github.com/NixOS/nixpkgs/assets/40547702/848d4670-1d2f-4912-9283-8cc80b89af17)

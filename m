From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Tue, 15 Jul 2025 07:44:12 +0000
Message-ID: <419026.c3072470263@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3072470263
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With yesterday's rebase to master, I am no longer able to build any of the IDEs because `jetbrains-jdk-jcef-21.0.6-b895.109` fails to build with the following error:
```
./jb/project/tools/linux/scripts/mkimages_x64.sh: line 35: BOOT_JDK: unbound variable
```

I think this should be fixed before we merge.

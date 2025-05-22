From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: Steam runtime error
Date: Thu, 22 May 2025 21:11:32 +0000
Message-ID: <359483.c2902582610@nixpkgs.nixlore.dev>
In-Reply-To: <359483@nixpkgs.nixlore.dev>
References: <359483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359483#issuecomment-2902582610
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Working with ProtonGE 10.3

Unfortunately still an issue for me with the latest package & GE 10-3, (fresh Bottles state):

```
steam-runtime-identify-library-abi: Failed to execute child process ?/sbin/ldconfig? (No such file or directory)
run.sh[1506525]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[1506525]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
env: /home/keenan/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by env)
```

I must be doing something with my Steam config that's triggering this.

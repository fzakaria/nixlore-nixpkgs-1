From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmake create has bug
Date: Wed, 04 Sep 2024 07:19:05 +0000
Message-ID: <314313.c2328101274@nixpkgs.nixlore.dev>
In-Reply-To: <314313@nixpkgs.nixlore.dev>
References: <314313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314313#issuecomment-2328101274
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
openat(AT_FDCWD, "/dev/shm/shm/xmake.lua", O_RDWR|O_CREAT|O_TRUNC, 0444)
```

miss write permission

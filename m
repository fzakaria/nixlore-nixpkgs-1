From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 15 Jun 2024 20:08:00 +0000
Message-ID: <315139.r2120846935@nixpkgs.nixlore.dev>
In-Reply-To: <315139@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#pullrequestreview-2120846935
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Most likely not an issue but there is the following error when building:

```
Failed obtaining PRETTY_NAME for Linux: PathNotFoundException: Cannot open file, path = '/usr/lib/os-release' (OS Error: No such file or directory, errno = 2)
```

Don’t know why the build is using `/usr/lib/os-release`, I always use `/etc/os-release` (which exists on NixOS).

Would be great to patch this upstream or in the package! But not mandatory IMO, since the package builds and works fine.

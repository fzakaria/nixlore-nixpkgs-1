From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: init at 0.3.0
Date: Sun, 12 May 2024 13:45:22 +0000
Message-ID: <310955.c2106252324@nixpkgs.nixlore.dev>
In-Reply-To: <310955@nixpkgs.nixlore.dev>
References: <310955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310955#issuecomment-2106252324
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-310955]$ ls results/glance/bin/
build-and-ship  glance
```

`build-and-ship` probably doesn't need to be included in the package?

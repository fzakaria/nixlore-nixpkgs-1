From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: add darwin to platforms for non darwin platforms
Date: Tue, 10 Jun 2025 02:18:31 +0000
Message-ID: <412303.c2957494935@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303#issuecomment-2957494935
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR, I see:

```
$ nix eval .#podman-desktop.meta --json | jq
{
...
  "platforms": [
    "x86_64-darwin",
    "x86_64-linux",
    "armv7l-linux",
    "aarch64-linux",
    "aarch64-darwin",
    "x86_64-darwin",
    "aarch64-darwin"
  ],
...
}
```

which doesn't seem right?

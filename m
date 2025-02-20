From: "TheMikeyRoss" <TheMikeyRoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bun: upgrade to 1.2
Date: Thu, 20 Feb 2025 14:59:03 +0000
Message-ID: <383668.c2671753339@nixpkgs.nixlore.dev>
In-Reply-To: <383668@nixpkgs.nixlore.dev>
References: <383668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383668#issuecomment-2671753339
X-GitHub-Login: TheMikeyRoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how can I use that with nixpacks?

This is currently my nixpacks.toml

```
phase.name]
nixPkgsArchive = 'f3b2dccb11982b692af3e7c73b084d7512f38e72'

[phases.setup]
nixPkgs = ['bun']
aptPkgs = ['build-essential']

[phases.install]
cmds = ['bun install']

[phases.build]
cmds = ['bun run build']

[start]
cmd = 'bun run start'
```

That hash is for the latest commit in nxpkg

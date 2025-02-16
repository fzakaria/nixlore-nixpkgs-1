From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Sun, 16 Feb 2025 14:41:59 +0000
Message-ID: <377863.c2661462408@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#issuecomment-2661462408
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Eval / Tag` failed with:

```
  /usr/bin/git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=2 origin 63f06a6847bf3518d14f886deeaa90d95889f1e2
  Error: fatal: remote error: upload-pack: not our ref 63f06a6847bf3518d14f886deeaa90d95889f1e2
  The process '/usr/bin/git' failed with exit code 128
  Waiting 10 seconds before trying again
  /usr/bin/git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=2 origin 63f06a6847bf3518d14f886deeaa90d95889f1e2
  Error: fatal: remote error: upload-pack: not our ref 63f06a6847bf3518d14f886deeaa90d95889f1e2
  The process '/usr/bin/git' failed with exit code 128
  Waiting 11 seconds before trying again
  /usr/bin/git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=2 origin 63f06a6847bf3518d14f886deeaa90d95889f1e2
  Error: fatal: remote error: upload-pack: not our ref 63f06a6847bf3518d14f886deeaa90d95889f1e2
  Error: The process '/usr/bin/git' failed with exit code 128
```

I believe it's an issue with the runner itself, not this PR. I will have to rebase to retrigger it.

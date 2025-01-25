From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sat, 25 Jan 2025 16:50:10 +0000
Message-ID: <355847.c2614027773@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2614027773
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this failure when pushing a commit to a r-ryantm PR (https://github.com/NixOS/nixpkgs/pull/376432).

```
Fetching the repository
  /usr/bin/git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=2 origin 9d4b004fbb88c54361ddebebb9dd9e89d36f5385
  Error: fatal: remote error: upload-pack: not our ref 9d4b004fbb88c54361ddebebb9dd9e89d36f5385
  The process '/usr/bin/git' failed with exit code 128
  Waiting 12 seconds before trying again
  /usr/bin/git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=2 origin 9d4b004fbb88c54361ddebebb9dd9e89d36f5385
  Error: fatal: remote error: upload-pack: not our ref 9d4b004fbb88c54361ddebebb9dd9e89d36f5385
  The process '/usr/bin/git' failed with exit code 128
  Waiting 10 seconds before trying again
  /usr/bin/git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=2 origin 9d4b004fbb88c54361ddebebb9dd9e89d36f5385
  Error: fatal: remote error: upload-pack: not our ref 9d4b004fbb88c54361ddebebb9dd9e89d36f5385
  Error: The process '/usr/bin/git' failed with exit code 128
```

Not bothering me too much, but thought people here would like to know...

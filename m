From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Sun, 27 Apr 2025 04:03:37 +0000
Message-ID: <402198.c2833007754@nixpkgs.nixlore.dev>
In-Reply-To: <402198@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#issuecomment-2833007754
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried rebasing the original with the `maintainers/scripts/auto-rebase/run.sh`  script but kept on running into this:

```
Cannot create a new backup.
A previous backup already exists in refs/original/
Force overwriting the backup with -f
```

My hack of removing `.git/refs/original` stopped working. Cherry-picking also has confusing diff's. Will figure something out.

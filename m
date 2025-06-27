From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: 8.17.13 -> 8.17.18
Date: Fri, 27 Jun 2025 16:50:18 +0000
Message-ID: <412461.c3013733328@nixpkgs.nixlore.dev>
In-Reply-To: <412461@nixpkgs.nixlore.dev>
References: <412461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412461#issuecomment-3013733328
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ugh. I thought nixpkgs-update would update this PR when 8.17.18 released, but apparently not? https://nixpkgs-update-logs.nix-community.org/fflogs/2025-06-10.log

```
fflogs 8.17.13 -> 8.17.18 https://github.com/RPGLogs/Uploaders-fflogs/releases
attrpath: fflogs
Checking auto update branch...
An auto update branch exists with message `fflogs: 8.17.13 -> 8.17.16`. New version is 8.17.18.
The auto update branch does not match or exceed the new version.
There might already be an open PR for this update:
- fflogs: 8.17.13 -> 8.17.16
  URL "https://api.github.com/repos/NixOS/nixpkgs/issues/412461"
```

I don't *think* there was any particular reason to wait, apart from to avoid the pain of an extra backport PR

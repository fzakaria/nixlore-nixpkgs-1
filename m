From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libfaketime: 0.9.10 -> 0.9.11"
Date: Thu, 05 Jun 2025 19:44:16 +0000
Message-ID: <414065.c2945899779@nixpkgs.nixlore.dev>
In-Reply-To: <414065@nixpkgs.nixlore.dev>
References: <414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065#issuecomment-2945899779
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I thought I already did this

He means in the commit's description. Example:
```
Revert "libfaketime: 0.9.10 -> 0.9.11"

Reverts https://github.com/NixOS/nixpkgs/pull/412913, as it breaks texlive on darwin.

ref. https://github.com/NixOS/nixpkgs/pull/413916
```

We're all used to `git commit -m -"..."` (or `jj commit -m`) and a single-line message. But you can enter multiple lines or use an editor to enter the whole thing.

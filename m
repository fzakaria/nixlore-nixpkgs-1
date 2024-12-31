From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emptyFile: use `builtins.path` instead of `runCommand`
Date: Tue, 31 Dec 2024 14:13:55 +0000
Message-ID: <369679.c2566486154@nixpkgs.nixlore.dev>
In-Reply-To: <369679@nixpkgs.nixlore.dev>
References: <369679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369679#issuecomment-2566486154
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted the `emptyDirectory` change, as `/var/empty` cannot be used in restricted mode... and git cannot represent empty directories, AFAIK.

TBH, that doesn't seem worth doing, given the potential for subtle problems.

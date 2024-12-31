From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emptyFile: use `builtins.path` instead of `runCommand`
Date: Tue, 31 Dec 2024 14:11:58 +0000
Message-ID: <369679.c2566484960@nixpkgs.nixlore.dev>
In-Reply-To: <369679@nixpkgs.nixlore.dev>
References: <369679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369679#issuecomment-2566484960
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Is it still desirable?  As I said on the o.g. comment, this is theoretically-breaking since it changes the type of `emptyFile` (and `emptyDirectory`)

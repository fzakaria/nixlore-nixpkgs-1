From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 12:46:40 +0000
Message-ID: <412888.c2927182840@nixpkgs.nixlore.dev>
In-Reply-To: <412888@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#issuecomment-2927182840
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be interested what it outputs if you execute the binary (either `--keep-failed` or `doInstallCheck=false;`), and pass ` -b -rn '1731627341 | strflocaltime("%F %T %z %Z")'` to it (outside a build environment). That would determine whether this can be fixed by setting some magical env var or that particular test needs to be disabled on darwin.

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbluray: fix withJava
Date: Sat, 25 May 2024 07:11:03 +0000
Message-ID: <310447.r2078801145@nixpkgs.nixlore.dev>
In-Reply-To: <310447@nixpkgs.nixlore.dev>
References: <310447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310447#pullrequestreview-2078801145
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I'd probably try to use `env.JAVA_HOME`, like with the other env vars above, though this is not important.
Also, it would be nice if you added a comment to avoid future accidental removals.

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>

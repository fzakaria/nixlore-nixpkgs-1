From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.20.3 -> 0.20.4
Date: Tue, 21 May 2024 20:22:19 +0000
Message-ID: <313385.r2069557173@nixpkgs.nixlore.dev>
In-Reply-To: <313385@nixpkgs.nixlore.dev>
References: <313385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313385#pullrequestreview-2069557173
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, changelog is just a single security-ish fix (don't look for headers in world-writable directory, but we normally shouldn't need them as BTF is enabled); let's just get it in.

Playing with new toys:  
@NixOS/nixpkgs-merge-bot merge

Reviewed-by: martinetd <martinetd@users.noreply.github.com>

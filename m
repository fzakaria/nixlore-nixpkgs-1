From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: 0.1.104 -> 0.1.112
Date: Thu, 26 Oct 2023 23:39:48 +0000
Message-ID: <263595.r1700790916@nixpkgs.nixlore.dev>
In-Reply-To: <263595@nixpkgs.nixlore.dev>
References: <263595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263595#pullrequestreview-1700790916
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I suspect that some ldflags may need to be updated as version information isn't included in the built binary:
```
[nix-shell:~/.cache/nixpkgs-review/pr-263595]$ flyctl version
flyctl v1970.1.1-dev darwin/arm64 Commit: <none> BuildDate: 1970-01-01T00:00:00Z BranchName: dev
```

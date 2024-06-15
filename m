From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Peigongdsd update kvmtool
Date: Sat, 15 Jun 2024 23:32:37 +0000
Message-ID: <319654.c2170970130@nixpkgs.nixlore.dev>
In-Reply-To: <319654@nixpkgs.nixlore.dev>
References: <319654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319654#issuecomment-2170970130
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peigongdsd by the [commit guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), you'll need to squash your commits into logical chunks. For this PR, it makes most sense to squash the changes into two commits or three commits:

```
maintainers: add peigongdsd
kvmtool: unstable-2023-07-12 -> unstable-2024-06-14
kvmtool: add peigongdsd as maintainer
```

Feel free to ask if you're unsure about the git operations needed to structure your changes like this

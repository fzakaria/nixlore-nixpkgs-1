From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: 5.0.0 -> 5.0.5
Date: Sat, 31 May 2025 17:02:43 +0000
Message-ID: <412194.c2925440472@nixpkgs.nixlore.dev>
In-Reply-To: <412194@nixpkgs.nixlore.dev>
References: <412194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412194#issuecomment-2925440472
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I raised #412718 separately to address this. Let me know if your ok merging this now.

Results of cherry-picking this PR with #412718 

```
$ ./result/bin/ticker --version
ticker version 5.0.5
```

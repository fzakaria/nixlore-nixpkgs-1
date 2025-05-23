From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils: Error linking libraries against `elfutils` with `undefined symbol: eu_search_tree_init`
Date: Fri, 23 May 2025 17:29:53 +0000
Message-ID: <373516.c2905239661@nixpkgs.nixlore.dev>
In-Reply-To: <373516@nixpkgs.nixlore.dev>
References: <373516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373516#issuecomment-2905239661
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git tag --contains f5d6e088f84dd05278c4698a21cbf1ff4569978d  
elfutils-0.193
```

It looks like v0.193 should contain the bugfix for this? So merging https://github.com/NixOS/nixpkgs/pull/402441 should resolve this

From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Sat, 28 Sep 2024 03:41:31 +0000
Message-ID: <331782.c2380388991@nixpkgs.nixlore.dev>
In-Reply-To: <331782@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#issuecomment-2380388991
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjgallag you’re pointing to upgrade logs, where a different version of lima is being built. Also, lines before this error are different:
```
[31mFATA[0m[0000] no such file or directory                    
[31mFATA[0m[0000] no such file or directory                    
[31mFATA[0m[0000] no such file or directory
```
This means that the binary was executed, but failed. Before this PR, the binary could not have been executed.

All in all, it seems like the new version does something different and fails with a different issue.

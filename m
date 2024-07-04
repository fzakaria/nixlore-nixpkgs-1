From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: fix docstubs linking target and add minor refactor WIP
Date: Thu, 04 Jul 2024 15:45:58 +0000
Message-ID: <324592.c2209263214@nixpkgs.nixlore.dev>
In-Reply-To: <324592@nixpkgs.nixlore.dev>
References: <324592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324592#issuecomment-2209263214
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should do it. I don't have my editor with LSP handy to try it out, so I am trusting that testing with input

```python
foo = "foo"
foo += "bar"
```
should work, since if I add a `foo += 1`, it complains about the incompatible types?

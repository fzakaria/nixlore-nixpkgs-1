From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: fix docstubs linking target and add minor refactor WIP
Date: Thu, 04 Jul 2024 16:17:25 +0000
Message-ID: <324592.c2209302976@nixpkgs.nixlore.dev>
In-Reply-To: <324592@nixpkgs.nixlore.dev>
References: <324592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324592#issuecomment-2209302976
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test it with something like:
```python
print(3)
noprint(3)
```
It should complain only about `noprint`

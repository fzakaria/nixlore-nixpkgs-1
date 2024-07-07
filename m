From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagstamon: 3.2.1 > 3.14.0
Date: Sun, 07 Jul 2024 13:11:13 +0000
Message-ID: <324033.c2212446002@nixpkgs.nixlore.dev>
In-Reply-To: <324033@nixpkgs.nixlore.dev>
References: <324033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324033#issuecomment-2212446002
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry for not being more clear. Adding yourself to the global maintainer list and updating a package is usually done in at least two commits (or potentially even three). Could you split your changes so that the commits looks something like this?

```
maintainers: add liberodark
nagstamon: 3.2.1 > 3.14.0
# and possibly also
nagstamon: add liberodark as maintainer
```

(also, you're missing a `:` in your current commit message)

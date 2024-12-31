From: "yrns" <yrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dict
Date: Tue, 31 Dec 2024 19:19:26 +0000
Message-ID: <368885.c2566670103@nixpkgs.nixlore.dev>
In-Reply-To: <368885@nixpkgs.nixlore.dev>
References: <368885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368885#issuecomment-2566670103
X-GitHub-Login: yrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/yrns/nixpkgs/commit/18479b84b3e035899b20390105f3494d8f5ca506) works on top of your PR, @sikmir. But not master. I'm not sure why. The archlinux package works with the latest flex. This is pertinent I think:

```
checking for library containing yywrap... no
configure: WARNING: yywrap not found; giving up on flex
```

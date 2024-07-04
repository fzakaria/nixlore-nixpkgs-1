From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Thu, 04 Jul 2024 10:07:11 +0000
Message-ID: <320941.c2208603565@nixpkgs.nixlore.dev>
In-Reply-To: <320941@nixpkgs.nixlore.dev>
References: <320941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320941#issuecomment-2208603565
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys I think something is broken with the stubs, builtins  (`int` , `type`, `print`,...) are showing as "Undefined"
I get it with something as simple as 
```python
a = 3
```

says  `(variable) a: Unknown`

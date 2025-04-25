From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.1.4 -> 3.0.0
Date: Fri, 25 Apr 2025 18:12:58 +0000
Message-ID: <401290.c2831099589@nixpkgs.nixlore.dev>
In-Reply-To: <401290@nixpkgs.nixlore.dev>
References: <401290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401290#issuecomment-2831099589
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building on aarch64-darwin, and it worked:

```
[nix-shell:~/Documents/github_repos/nixpkgs]$ python
Python 3.13.2 (main, Feb  4 2025, 14:51:09) [Clang 19.1.7 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import xgboost as xgb
>>> xgb.__version__
'3.0.0'
>>>
```

same on linux

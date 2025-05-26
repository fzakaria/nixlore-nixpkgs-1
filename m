From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: 0.19.0 -> 0.20.0
Date: Mon, 26 May 2025 09:16:08 +0000
Message-ID: <410899.r2867790383@nixpkgs.nixlore.dev>
In-Reply-To: <410899@nixpkgs.nixlore.dev>
References: <410899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410899#pullrequestreview-2867790383
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Passes basic runtime tests as:

```
$ nix shell github:NixOS/nixpkgs/pull/410899/merge#{rustc,evcxr}
$$ evcxr
Welcome to evcxr. For help, type :help
>> 42isize.isqrt()
6
```

Reviewed-by: trofi <trofi@users.noreply.github.com>

From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Sat, 14 Jun 2025 12:49:15 +0000
Message-ID: <415707.c2972742130@nixpkgs.nixlore.dev>
In-Reply-To: <415707@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#issuecomment-2972742130
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the very clear explanation !

Awesome that you found a solution

---

I didn't had issue with `gk/dgraph/badger` even when re-using the same `HOME` (putting it before the function declaration)

---

The generated file starts with

```txt
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
no config file found
```

Generating an empty config file solve this

---

I didn't known the `timeout` command

By setting `HOME` and without `timeout`, it works but it takes more times

I reduced `timeout` from `3` to `1`, the build is faster

---

I added a basic test

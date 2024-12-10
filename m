From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 1.2 -> 1.3
Date: Tue, 10 Dec 2024 12:59:15 +0000
Message-ID: <349697.c2531571188@nixpkgs.nixlore.dev>
In-Reply-To: <349697@nixpkgs.nixlore.dev>
References: <349697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349697#issuecomment-2531571188
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI `guile` is broken on staging on Darwin with this error:

```
guile> checking whether libunistring was built with iconv support... no
guile> configure: error: No iconv support.  Please recompile libunistring with iconv enabled.
```

and git bisect confirmed that this PR caused it.

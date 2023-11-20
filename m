From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Mon, 20 Nov 2023 08:51:11 +0000
Message-ID: <266362.c1818478946@nixpkgs.nixlore.dev>
In-Reply-To: <266362@nixpkgs.nixlore.dev>
References: <266362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362#issuecomment-1818478946
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But then you have to get into what full means. What if you have

```
foo-master.tar.gz
foo-1.2.tar.gz
```

Is that a `foo-1` man page, archived and compressed?

Determining which part of the file name is extension is up to the caller, not up to `fileFilter`. It can not have the domain knowledge, so it must not try.

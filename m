From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-dnscollector: init package
Date: Sat, 26 Oct 2024 20:51:39 +0000
Message-ID: <351194.c2439732911@nixpkgs.nixlore.dev>
In-Reply-To: <351194@nixpkgs.nixlore.dev>
References: <351194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351194#issuecomment-2439732911
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is missing some `ldflags` for embedding version info.

https://github.com/dmachard/go-dnscollector/blob/v1.1.0/Makefile#L21-L24
https://github.com/dmachard/go-dnscollector/blob/v1.1.0/.goreleaser.yml#L12-L15

```bash
# result/bin/go-dnscollector -version

# (empty newline)
```

Is this something you feel confident fixing yourself @shift?
And if you want you can add a version test as well.

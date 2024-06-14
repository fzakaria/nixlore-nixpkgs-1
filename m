From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason.tests.hello: Prevent unnecessary rebuilds
Date: Fri, 14 Jun 2024 19:54:59 +0000
Message-ID: <319883.r2119153707@nixpkgs.nixlore.dev>
In-Reply-To: <319883@nixpkgs.nixlore.dev>
References: <319883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319883#pullrequestreview-2119153707
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ diff -r -u4 /nix/store/25l30p5bvlbx9vwlcm9xzwdhfry6jpvd-hello /nix/store/v6ksi5axmss74116q2h2plfpz4s7bb4f-source
Only in /nix/store/25l30p5bvlbx9vwlcm9xzwdhfry6jpvd-hello: default.nix
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

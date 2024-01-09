From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux kernels 2024-01-09
Date: Tue, 09 Jan 2024 21:27:03 +0000
Message-ID: <279815.c1883821631@nixpkgs.nixlore.dev>
In-Reply-To: <279815@nixpkgs.nixlore.dev>
References: <279815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279815#issuecomment-1883821631
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

already succeeded on linux platforms:

```
@ofborg
linux_latest-libre, linux_latest-libre.passthru.tests on aarch64-linux — Success
[Details](https://github.com/NixOS/nixpkgs/pull/279815/checks?check_run_id=20318531464)
@ofborg
linux_latest-libre, linux_latest-libre.passthru.tests on x86_64-linux — Success
```

only queued for darwin:

```
@ofborg
linux_latest-libre, linux_latest-libre.passthru.tests on aarch64-darwin Queued — Waiting to run this check...
```

merging as is

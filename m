From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-sliding-sync: 0.99.12 -> 0.99.13
Date: Tue, 05 Dec 2023 22:24:34 +0000
Message-ID: <272263.r1766219385@nixpkgs.nixlore.dev>
In-Reply-To: <272263@nixpkgs.nixlore.dev>
References: <272263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272263#pullrequestreview-1766219385
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

They yet again forgot to bump their hardcoded version string in https://github.com/matrix-org/sliding-sync/blob/v0.99.13/cmd/syncv3/main.go#L31

```
❯ result/bin/syncv3
Sync v3 [0.99.12] (refs/tags/v0.99.13)

[...]
```

Looks good to me otherwise.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>

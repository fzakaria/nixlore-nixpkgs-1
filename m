From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.27.0 -> 0.28.0
Date: Tue, 08 Oct 2024 01:21:55 +0000
Message-ID: <347155.r2353191909@nixpkgs.nixlore.dev>
In-Reply-To: <347155@nixpkgs.nixlore.dev>
References: <347155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347155#pullrequestreview-2353191909
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested on aarch64/darwin.

```bash
❯ nix build 'github:r-ryantm/nixpkgs/332dc894d044661e8372909dac0a3615180e3e76#regal'

❯ ls result/bin/regal
result/bin/regal

❯ ./result/bin/regal version  
Version:    0.28.0
Go Version: go1.22.7
Platform:   darwin/arm64
Commit:     0.28.0
Timestamp:  unknown
Hostname:   unknown
```

It looks good to me.

Reviewed-by: rinx <rinx@users.noreply.github.com>

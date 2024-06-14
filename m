From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.saxpy: Avoid unnecessary rebuilds
Date: Fri, 14 Jun 2024 20:01:38 +0000
Message-ID: <319886.r2119177718@nixpkgs.nixlore.dev>
In-Reply-To: <319886@nixpkgs.nixlore.dev>
References: <319886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319886#pullrequestreview-2119177718
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ diff -r -u4 /nix/store/3ddb1p4zrimhf3r62dbpgqp64s9l9l7y-saxpy /nix/store/c8wbfac4a7b50pvkiszlq924a9vr1cp3-source
Only in /nix/store/3ddb1p4zrimhf3r62dbpgqp64s9l9l7y-saxpy: default.nix
```

I did built `cudaPackages.saxpy` before and after also.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

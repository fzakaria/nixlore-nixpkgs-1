From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapcache: fix darwin build
Date: Fri, 25 Apr 2025 06:17:36 +0000
Message-ID: <401616.r2793098154@nixpkgs.nixlore.dev>
In-Reply-To: <401616@nixpkgs.nixlore.dev>
References: <401616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401616#pullrequestreview-2793098154
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@yzx9 , thank you very much for this PR !

Fix looks good.

Package is successfully building on my machine:
```
nix-build --argstr system aarch64-darwin -A mapcache
nix-build --argstr system x86_64-darwin -A mapcache
```

Reviewed-by: imincik <imincik@users.noreply.github.com>

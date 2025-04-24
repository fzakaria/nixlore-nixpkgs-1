From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: use correct version of xercesc
Date: Thu, 24 Apr 2025 22:39:11 +0000
Message-ID: <401057.r2792670553@nixpkgs.nixlore.dev>
In-Reply-To: <401057@nixpkgs.nixlore.dev>
References: <401057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401057#pullrequestreview-2792670553
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds successfully for me on `x86_64-linux`:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -E 'with import ./. {}; ovftool.override { acceptBroadcomEula = true; }'
...
$ ./result/bin/ovftool --version
VMware ovftool 4.6.3 (build-24031167)
```

Reviewed-by: sarcasticadmin <sarcasticadmin@users.noreply.github.com>

From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plumed: allow for ILP64 builds
Date: Tue, 16 Jul 2024 09:01:38 +0000
Message-ID: <327503.r2179647714@nixpkgs.nixlore.dev>
In-Reply-To: <327503@nixpkgs.nixlore.dev>
References: <327503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327503#pullrequestreview-2179647714
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is no such option as `--enable-ilp64`:

```
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/47693cpc6lklyyhbvdykihsqizqhgznl-plumed-2.9.1 --enable-ilp64
plumed> configure: WARNING: unrecognized options: --disable-static, --enable-ilp64
```

and also no such thing in the plumed source code: https://github.com/search?q=repo%3Aplumed%2Fplumed2%20ilp64&type=code

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Wed, 06 Nov 2024 16:58:42 +0000
Message-ID: <352976.c2460312281@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#issuecomment-2460312281
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.certbot-dns-{cloudflare,ovh,rfc2136,route53} fails to build on master, complaining

```
DeprecationWarning: CSR support in pyOpenSSL is deprecated. You should use ...
```

I filed an issue in Nixpkgs (#354054). Such issue might also need to be upstreamed.

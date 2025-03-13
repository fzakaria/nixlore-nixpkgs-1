From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Thu, 13 Mar 2025 01:08:44 +0000
Message-ID: <369283.r2680198157@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#pullrequestreview-2680198157
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran the update Python script with `time` on my x86_64-linux NixOS tablet booted from an USB stick (which means significantly slower disk I/O), and it takes 18 minutes to regenerate the whole file.

Here's the time spent:
```
real	18m8.662s
user	3m29.782s
sys	0m40.777s
```

Potential improvements include documentation in the Nixpkgs Reference Manual and test running. Still, I think it's okay to merge this PR as-is to bring Typst packages to Nixpkgs users.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>

From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Tue, 18 Feb 2025 05:53:33 +0000
Message-ID: <382967.c2664683028@nixpkgs.nixlore.dev>
In-Reply-To: <382967@nixpkgs.nixlore.dev>
References: <382967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382967#issuecomment-2664683028
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this should be targeting staging as there are:

```
-------- Impacted packages on 'x86_64-linux' ---------
508 packages updated:
```
```
--------- Impacted packages on 'aarch64-linux' ---------
456 packages updated:
```

when running `nixpkgs-review` and quite many failures, in addition to a lot of rebuilds. Picture below

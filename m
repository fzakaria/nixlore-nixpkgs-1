From: "krad246" <krad246@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.0 -> 1.84.1
Date: Thu, 19 Jun 2025 13:48:08 +0000
Message-ID: <412896.c2988173395@nixpkgs.nixlore.dev>
In-Reply-To: <412896@nixpkgs.nixlore.dev>
References: <412896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412896#issuecomment-2988173395
X-GitHub-Login: krad246
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not specifically the same version but it is a very similar one. I'm running into this issue consistently:

```
> --- FAIL: TestProfileManagementWindows (0.00s)
>     profiles_test.go:493: user: unknown userid 56930
> FAIL
> FAIL	tailscale.com/ipn/ipnlocal	7.662s
> FAIL
```

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .git-blame-ignore-revs: add formatting change for READMEs
Date: Sun, 29 Jun 2025 19:38:33 +0000
Message-ID: <421095.rc2173891360@nixpkgs.nixlore.dev>
In-Reply-To: <421095.patch.0cbe63b03b73@nixpkgs.nixlore.dev>
References: <421095@nixpkgs.nixlore.dev> <421095.patch.0cbe63b03b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421095#discussion_r2173891360
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -269,3 +269,6 @@ a034fb50f79816c6738fb48b48503b09ea3b0132
>  
>  # nixos/redmine: Get rid of global lib expansions
>  d7f1102f04c58b2edfc74c9a1d577e3aebfca775
> +
> +# **/README.md: one sentence per line
> +b4532efe93882ae2e3fc579929a42a5a56544146

Shouldn't we list all 4 commits?

```suggestion
3d505c03610b6102af6d870ae3506a151cef1f68
60e35e4ded6e91524364a74b3b4ec233ed9321f2
99f2e655d9db009ee0b4ede3edced5f6c882c7f4
b4532efe93882ae2e3fc579929a42a5a56544146
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.3.53 -> 6.3.54
Date: Fri, 09 Feb 2024 16:47:13 +0000
Message-ID: <287493.rc1484568870@nixpkgs.nixlore.dev>
In-Reply-To: <287493.patch.b6e054d84e5d@nixpkgs.nixlore.dev>
References: <287493@nixpkgs.nixlore.dev> <287493.patch.b6e054d84e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287493#discussion_r1484568870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/gemset.nix b/pkgs/tools/security/metasploit/gemset.nix
> @@ -664,12 +664,12 @@
>      platforms = [];
>      source = {
>        fetchSubmodules = false;
> -      rev = "038a5b20f97601ac1f73edcc4642f1add35ef08f";
> -      sha256 = "0fyanig74skj9bav38kn3qnr450l408s4jxd1fhlpb5dv6m2yq1c";
> +      rev = "59122f9afd18c1e41a2a66870f1d986896f05216";
> +      sha256 = "0hxj0r296g4qch23jqwavz3y5s1bmgb15nhy4vmkp2w6m8syr3g3";

```suggestion
      hash = "0hxj0r296g4qch23jqwavz3y5s1bmgb15nhy4vmkp2w6m8syr3g3";
```

From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shfmt: 3.9.0 -> 3.10.0
Date: Mon, 21 Oct 2024 03:19:12 +0000
Message-ID: <350110.rc1808050863@nixpkgs.nixlore.dev>
In-Reply-To: <350110.patch.4787d7347f49@nixpkgs.nixlore.dev>
References: <350110@nixpkgs.nixlore.dev> <350110.patch.4787d7347f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350110#discussion_r1808050863
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/shfmt/default.nix b/pkgs/tools/text/shfmt/default.nix
> @@ -2,16 +2,16 @@
> [...]
>    pname = "shfmt";
> -  version = "3.9.0";
> +  version = "3.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "mvdan";
>      repo = "sh";
>      rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
While we're manually updating.

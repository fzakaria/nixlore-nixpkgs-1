From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: 6.0.1 -> 6.1.0
Date: Fri, 18 Oct 2024 02:26:33 +0000
Message-ID: <343717.rc1805746644@nixpkgs.nixlore.dev>
In-Reply-To: <343717.patch.bf82581fda88@nixpkgs.nixlore.dev>
References: <343717@nixpkgs.nixlore.dev> <343717.patch.bf82581fda88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343717#discussion_r1805746644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
> @@ -35,23 +35,23 @@ let
> [...]
> +  version = "6.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "moonlight-stream";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-zrl8WPXvQ/7FTqFnpwoXEJ85prtgJWoWNsdckw5+JHI=";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "moonlight-qt";
```

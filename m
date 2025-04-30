From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sherlock-launcher: init at 0.1.10
Date: Wed, 30 Apr 2025 10:04:58 +0000
Message-ID: <403004.rc2068358626@nixpkgs.nixlore.dev>
In-Reply-To: <403004.patch.61dee0330f46@nixpkgs.nixlore.dev>
References: <403004@nixpkgs.nixlore.dev> <403004.patch.61dee0330f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403004#discussion_r2068358626
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherlock-launcher/package.nix b/pkgs/by-name/sh/sherlock-launcher/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "sherlock-launcher";
> +  version = "0.1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "Skxxtz";
> +    repo = "sherlock";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-PCgnGRujbeQ2ckXYGAU38+WxGTpIayPVOL3ivnPYFwQ=";

```suggestion
    hash = "sha256-PCgnGRujbeQ2ckXYGAU38+WxGTpIayPVOL3ivnPYFwQ=";
```
- #325892

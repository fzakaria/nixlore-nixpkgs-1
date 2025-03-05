From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-tui: use fetchCargoVendor & 0.8.0 -> 0.8.1
Date: Wed, 05 Mar 2025 23:47:35 +0000
Message-ID: <387438.rc1982342749@nixpkgs.nixlore.dev>
In-Reply-To: <387438.patch.6ab11f86fb4f@nixpkgs.nixlore.dev>
References: <387438@nixpkgs.nixlore.dev> <387438.patch.6ab11f86fb4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387438#discussion_r1982342749
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/youtube-tui/default.nix b/pkgs/applications/video/youtube-tui/default.nix
> @@ -17,21 +17,17 @@
> [...]
>    pname = "youtube-tui";
> -  version = "0.8.0";
> +  version = "0.8.1";
>  
>    src = fetchFromGitHub {
>      owner = "Siriusmart";
>      repo = "youtube-tui";
>      rev = "v${version}";

Might be a good time to use `tag` here instead

```suggestion
    tag = "v${version}";
```

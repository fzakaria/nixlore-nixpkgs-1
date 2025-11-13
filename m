From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaymsg_workspace: init at 0.1.1
Date: Thu, 13 Nov 2025 05:41:14 +0000
Message-ID: <406209.rc2521621688@nixpkgs.nixlore.dev>
In-Reply-To: <406209.patch.bc21031be351@nixpkgs.nixlore.dev>
References: <406209@nixpkgs.nixlore.dev> <406209.patch.bc21031be351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406209#discussion_r2521621688
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaymsg_workspace/package.nix b/pkgs/by-name/sw/swaymsg_workspace/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "berezowski";
> +    repo = "swaymsg_workspace";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-yP8YRcedK4O0tJBeWUqAlsGWwrWWY5QjIYHk+aD/rVc=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
 no need

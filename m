From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlabels: init at 1.0.0
Date: Fri, 08 Aug 2025 22:32:22 +0000
Message-ID: <420010.rc2264083784@nixpkgs.nixlore.dev>
In-Reply-To: <420010.patch.a6cb518624e4@nixpkgs.nixlore.dev>
References: <420010@nixpkgs.nixlore.dev> <420010.patch.a6cb518624e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420010#discussion_r2264083784
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamlabels/package.nix b/pkgs/by-name/st/streamlabels/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FAu00SucWHMQbhp9mJYIdPWtbiny09LABYkeZdV10GQ=";
> +  };
> +
> +  vendorHash = "sha256-eZQe8gstzj9BxjuZiXV1UFnuzjICJBFjiTpJNGFiyFI=";
> +
> +  meta = {
> +    description = "A small go app to get basic stream labels for twitch";

```suggestion
    description = "Get basic stream labels for twitch";
```
Not start with the definite or an indefinite article.

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README: Adjust version digit requirement from must to should
Date: Mon, 15 Jul 2024 15:26:51 +0000
Message-ID: <327160.rc1678014639@nixpkgs.nixlore.dev>
In-Reply-To: <327160.patch.9d200e24e396@nixpkgs.nixlore.dev>
References: <327160@nixpkgs.nixlore.dev> <327160.patch.9d200e24e396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327160#discussion_r1678014639
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -347,7 +347,7 @@ There are a few naming guidelines:
>  
>  - The `pname` and the `version` attribute _must not_ contain uppercase letters — e.g., `"mplayer"` instead of `"MPlayer"`.
>  
> -- The `version` attribute _must_ start with a digit e.g., `"0.3.1rc2"`.
> +- The `version` attribute _should_ start with a digit e.g., `"0.3.1rc2"` or `"0-unstable-1970-01-01"`.

```suggestion
- The `version` attribute _must_ start with a digit e.g., `"0.3.1rc2"` or `"0-unstable-1970-01-01"`.
```

Missed the second part of this earlier. I'm fine with having just the second example (9d200e24e396b1ad4d042865b21455191578f973) without the `must` -> `should` change.

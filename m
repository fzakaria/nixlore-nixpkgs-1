From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README: Adjust version digit requirement from must to should
Date: Sat, 10 Aug 2024 17:38:17 +0000
Message-ID: <327160.rc1712679963@nixpkgs.nixlore.dev>
In-Reply-To: <327160.rc1678014639@nixpkgs.nixlore.dev>
References: <327160@nixpkgs.nixlore.dev> <327160.rc1678014639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327160#discussion_r1712679963
X-GitHub-Login: infinisil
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

https://github.com/NixOS/nixpkgs/pull/333041 is now merged, seems like this one can be closed?

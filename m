From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsign: init at 7.2
Date: Mon, 14 Jul 2025 04:38:34 +0000
Message-ID: <424990.rc2203832652@nixpkgs.nixlore.dev>
In-Reply-To: <424990.patch.a9c1dfc9d387@nixpkgs.nixlore.dev>
References: <424990@nixpkgs.nixlore.dev> <424990.patch.a9c1dfc9d387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424990#discussion_r2203832652
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsign/package.nix b/pkgs/by-name/js/jsign/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  # For build from non-release, increment version by one and add -SNAPSHOT
> +  # e.g. 7.2-SNAPSHOT
> +  version = "7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ebourg";
> +    repo = "jsign";
> +    rev = version;

```suggestion
    tag = version;
```

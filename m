From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sockstat: init at 1.1.0
Date: Mon, 20 Jan 2025 20:43:16 +0000
Message-ID: <375344.rc1922832156@nixpkgs.nixlore.dev>
In-Reply-To: <375344.patch.be661baa7d89@nixpkgs.nixlore.dev>
References: <375344@nixpkgs.nixlore.dev> <375344.patch.be661baa7d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375344#discussion_r1922832156
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sockstat/package.nix b/pkgs/by-name/so/sockstat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "sockstat";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mezantrop";
> +    repo = "sockstat";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-7VfideKNWlWb9nnAL2TK7HiD0T5EJsQiagT2kPMwrdA=";

```suggestion
    hash = "sha256-7VfideKNWlWb9nnAL2TK7HiD0T5EJsQiagT2kPMwrdA=";
```

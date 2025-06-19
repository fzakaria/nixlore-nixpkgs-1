From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spiffe-vault: init at 0.6.2
Date: Thu, 19 Jun 2025 22:55:48 +0000
Message-ID: <418227.rc2157742489@nixpkgs.nixlore.dev>
In-Reply-To: <418227.patch.fa9b8587a8ff@nixpkgs.nixlore.dev>
References: <418227@nixpkgs.nixlore.dev> <418227.patch.fa9b8587a8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418227#discussion_r2157742489
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spiffe-vault/package.nix b/pkgs/by-name/sp/spiffe-vault/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "spiffe-vault";
> +  version = "0.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "philips-labs";
> +    repo = "spiffe-vault";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

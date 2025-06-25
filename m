From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlabels: init at 1.0.0
Date: Wed, 25 Jun 2025 12:10:39 +0000
Message-ID: <419840.rc2166562534@nixpkgs.nixlore.dev>
In-Reply-To: <419840.r2957902957@nixpkgs.nixlore.dev>
References: <419840@nixpkgs.nixlore.dev> <419840.r2957902957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419840#discussion_r2166562534
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tekens-streamlabels/package.nix b/pkgs/by-name/te/tekens-streamlabels/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule rec {
> +  pname = "tekens-streamlabels";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "teken";
> +    repo = "streamlabels";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

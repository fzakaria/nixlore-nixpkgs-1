From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasttrackml: init at 0.6.0
Date: Tue, 24 Jun 2025 15:07:33 +0000
Message-ID: <419269.rc2164281241@nixpkgs.nixlore.dev>
In-Reply-To: <419269.patch.5186488c7a78@nixpkgs.nixlore.dev>
References: <419269@nixpkgs.nixlore.dev> <419269.patch.5186488c7a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419269#discussion_r2164281241
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasttrackml/package.nix b/pkgs/by-name/fa/fasttrackml/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "fasttrackml";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "G-Research";
> +    repo = "fasttrackml";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

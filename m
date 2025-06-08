From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csend: init at 0.1.1
Date: Sun, 08 Jun 2025 16:40:19 +0000
Message-ID: <407578.rc2134764307@nixpkgs.nixlore.dev>
In-Reply-To: <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
References: <407578@nixpkgs.nixlore.dev> <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407578#discussion_r2134764307
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csend/package.nix b/pkgs/by-name/cs/csend/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "csend";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "matthewdeaves";
> +    repo = "csend";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

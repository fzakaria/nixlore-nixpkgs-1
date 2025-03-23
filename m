From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdbctl: init at 1.0.0
Date: Sun, 23 Mar 2025 01:43:54 +0000
Message-ID: <392023.rc2008989562@nixpkgs.nixlore.dev>
In-Reply-To: <392023.patch.deebf9d077c4@nixpkgs.nixlore.dev>
References: <392023@nixpkgs.nixlore.dev> <392023.patch.deebf9d077c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392023#discussion_r2008989562
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asdbctl/package.nix b/pkgs/by-name/as/asdbctl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "asdbctl";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "juliuszint";
> +    repo = "asdbctl";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

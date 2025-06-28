From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voikko-fi: init at 2.5
Date: Sat, 28 Jun 2025 12:55:20 +0000
Message-ID: <420749.rc2173234590@nixpkgs.nixlore.dev>
In-Reply-To: <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
References: <420749@nixpkgs.nixlore.dev> <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420749#discussion_r2173234590
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voikko-fi/package.nix b/pkgs/by-name/vo/voikko-fi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "voikko-fi";
> +  version = "2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "voikko";
> +    repo = "corevoikko";
> +    rev = "rel-voikko-fi-${finalAttrs.version}";

```suggestion
    tag = "rel-voikko-fi-${finalAttrs.version}";
```

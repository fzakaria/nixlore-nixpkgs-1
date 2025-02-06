From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwe: init at 0.0.17
Date: Thu, 06 Feb 2025 00:25:56 +0000
Message-ID: <379477.rc1943862087@nixpkgs.nixlore.dev>
In-Reply-To: <379477.patch.dde19949debe@nixpkgs.nixlore.dev>
References: <379477@nixpkgs.nixlore.dev> <379477.patch.dde19949debe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379477#discussion_r1943862087
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "iwe";
> +  version = "0.0.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "iwe-org";
> +    repo = pname;
> +    rev = "c5fc0f54925e47ef911de71067dce1ed6f1dfec5";

```suggestion
    tag = "iwe-v${version}";
```

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pio: init at 0.4.0
Date: Tue, 30 Jan 2024 09:22:09 +0000
Message-ID: <280590.rc1470834166@nixpkgs.nixlore.dev>
In-Reply-To: <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
References: <280590@nixpkgs.nixlore.dev> <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280590#discussion_r1470834166
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pio/package.nix b/pkgs/by-name/pi/pio/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "pio";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "siiptuo";
> +    repo = "pio";
> +    rev = version;
> +    hash = "sha256:1mmf4hyjjlm34ciabnmkvsc4gbcxywfcldxjhi9ksfaldpw8c7l9";

```suggestion
    hash = "sha256-1mmf4hyjjlm34ciabnmkvsc4gbcxywfcldxjhi9ksfaldpw8c7l9";
```

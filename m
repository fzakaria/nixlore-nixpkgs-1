From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Sat, 11 Oct 2025 20:26:58 +0000
Message-ID: <377643.rc2423121087@nixpkgs.nixlore.dev>
In-Reply-To: <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev> <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#discussion_r2423121087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  pname = "lmms";
> +  version = "0-unstable-2025-01-28";
> +
> +  src = fetchFromGitHub {
> +    owner = "LMMS";
> +    repo = "lmms";
> +    rev = "2c674eca3accbc6dab6f5aacbf34f7bd85af767e";
> +    sha256 = "sha256-jq3Wog5BHBWIq5iLEBrHWIvYSzmKsCdb63Nu7j9kJRY=";

```suggestion
    hash = "sha256-jq3Wog5BHBWIq5iLEBrHWIvYSzmKsCdb63Nu7j9kJRY=";
```

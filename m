From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splayer: init at 3.0.0-beta.1
Date: Thu, 26 Jun 2025 03:01:48 +0000
Message-ID: <420058.rc2168002465@nixpkgs.nixlore.dev>
In-Reply-To: <420058.patch.6bff9c905f17@nixpkgs.nixlore.dev>
References: <420058@nixpkgs.nixlore.dev> <420058.patch.6bff9c905f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420058#discussion_r2168002465
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  version = "3.0.0-beta.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "imsyy";
> +    repo = "SPlayer";
> +    rev = "v${final.version}";
> +    fetchSubmodules = false;
> +    sha256 = "sha256-Sw5L474gowpOVkIc3CHWVEzknMgJvBmtNXRCxzwY8BA=";

```suggestion
    tag = "v${final.version}";
    fetchSubmodules = false;
    hash = "sha256-Sw5L474gowpOVkIc3CHWVEzknMgJvBmtNXRCxzwY8BA=";
```

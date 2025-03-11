From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan-exporter: init at 0.0.6
Date: Tue, 11 Mar 2025 23:08:59 +0000
Message-ID: <388935.rc1990253603@nixpkgs.nixlore.dev>
In-Reply-To: <388935.patch.954d7a973791@nixpkgs.nixlore.dev>
References: <388935@nixpkgs.nixlore.dev> <388935.patch.954d7a973791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388935#discussion_r1990253603
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plan-exporter/package.nix b/pkgs/by-name/pl/plan-exporter/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "plan-exporter";
> +  version = "0.0.6";
> +  src = fetchFromGitHub {
> +    owner = "agneum";
> +    repo = "plan-exporter";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

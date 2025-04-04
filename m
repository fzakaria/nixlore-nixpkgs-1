From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qvge: 0.6.3 -> 0.6.3-unstable-2024-04-08
Date: Fri, 04 Apr 2025 16:42:35 +0000
Message-ID: <396000.rc2029134246@nixpkgs.nixlore.dev>
In-Reply-To: <396000.patch.651ceef8830b@nixpkgs.nixlore.dev>
References: <396000@nixpkgs.nixlore.dev> <396000.patch.651ceef8830b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396000#discussion_r2029134246
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qvge/default.nix b/pkgs/applications/graphics/qvge/default.nix
> @@ -12,13 +12,14 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ArsMasiuk";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-rtbUAp3l0VZsu+D9HCHM3q0UkDLflw50rYRq/LP4Wu4=";
> +    #tag = "v${version}";
> +    rev = "5751948358d407673cfda10f52892683be143d42";
> +    sha256 = "sha256-Rh8ahS/9x2aWu4THjLKoog58+yJoCQ6GETaAQTW4Hq8=";

```suggestion
    hash = "sha256-Rh8ahS/9x2aWu4THjLKoog58+yJoCQ6GETaAQTW4Hq8=";
```

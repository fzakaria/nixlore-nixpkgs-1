From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-browser-transition: init at 0.1.3
Date: Sat, 24 May 2025 18:00:02 +0000
Message-ID: <409039.rc2105895739@nixpkgs.nixlore.dev>
In-Reply-To: <409039.patch.a75155a9edd2@nixpkgs.nixlore.dev>
References: <409039@nixpkgs.nixlore.dev> <409039.patch.a75155a9edd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409039#discussion_r2105895739
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "obs-browser-transition";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "exeldro";
> +    repo = "obs-browser-transition";
> +    rev = version;
> +    sha256 = "sha256-m5UDqnqipkybXAZqS7c2Sj/mJKrDBkXElyc0I+c1BmE=";

```suggestion
    tag = version;
    hash = "sha256-m5UDqnqipkybXAZqS7c2Sj/mJKrDBkXElyc0I+c1BmE=";
```

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gefyra: init at 2.3.1
Date: Wed, 30 Jul 2025 12:10:26 +0000
Message-ID: <400103.rc2242431945@nixpkgs.nixlore.dev>
In-Reply-To: <400103.patch.b3383412b09e@nixpkgs.nixlore.dev>
References: <400103@nixpkgs.nixlore.dev> <400103.patch.b3383412b09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400103#discussion_r2242431945
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "gefyra";
> +  version = "2.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gefyrahq";
> +    repo = "gefyra";
> +    rev = version;
> +    sha256 = "sha256-piF/h2g9NeLbSVC5YjfcN1Hq+LWXe+Ib3LolA/vOZdw=";

```suggestion
    hash = "sha256-piF/h2g9NeLbSVC5YjfcN1Hq+LWXe+Ib3LolA/vOZdw=";
```

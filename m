From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trelby: init at 2.4.15
Date: Wed, 28 May 2025 13:45:04 +0000
Message-ID: <411523.rc2111964776@nixpkgs.nixlore.dev>
In-Reply-To: <411523.patch.cea7fa48963c@nixpkgs.nixlore.dev>
References: <411523@nixpkgs.nixlore.dev> <411523.patch.cea7fa48963c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411523#discussion_r2111964776
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trelby/package.nix b/pkgs/by-name/tr/trelby/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "trelby";
> +  version = "2.4.15";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "trelby";
> +    repo = "trelby";
> +    rev = "${version}";

```suggestion
    tag = "${version}";
```

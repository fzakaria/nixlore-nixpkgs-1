From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahconsole: init at 0.1.3
Date: Mon, 12 Aug 2024 09:11:02 +0000
Message-ID: <333748.rc1713407607@nixpkgs.nixlore.dev>
In-Reply-To: <333748.r2232428458@nixpkgs.nixlore.dev>
References: <333748@nixpkgs.nixlore.dev> <333748.r2232428458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333748#discussion_r1713407607
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yeahconsole/default.nix b/pkgs/applications/misc/yeahconsole/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "yeahconsole";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "jceb";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Ea6erNF9hEhDHlWLctu1SHFVoXXXsPeWUbvCBSZwn4s=";

```suggestion
    hash = "sha256-Ea6erNF9hEhDHlWLctu1SHFVoXXXsPeWUbvCBSZwn4s=";
```

From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moondeck-buddy: init at 1.6.3
Date: Mon, 12 May 2025 03:04:56 +0000
Message-ID: <375287.rc2083746330@nixpkgs.nixlore.dev>
In-Reply-To: <375287.patch.daa6992e93a4@nixpkgs.nixlore.dev>
References: <375287@nixpkgs.nixlore.dev> <375287.patch.daa6992e93a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375287#discussion_r2083746330
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moondeck-buddy/package.nix b/pkgs/by-name/mo/moondeck-buddy/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.6.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "FrogTheFrog";
> +    repo = "moondeck-buddy";
> +    tag = "v${finalAttrs.version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-CcORcojz3jh1UZpq5qjDv+YktXC+F8t+r7E1SFyFkmw=";

```suggestion
    hash = "sha256-ASqEyhELzOz0sU5sysluay0pMqiBj1lFCEWMQ0oe8YE=";
```

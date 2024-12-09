From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Mon, 09 Dec 2024 23:20:44 +0000
Message-ID: <363469.rc1876898585@nixpkgs.nixlore.dev>
In-Reply-To: <363469.patch.2acc66e10449@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.patch.2acc66e10449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1876898585
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maddy-markdown/package.nix b/pkgs/by-name/ma/maddy-markdown/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "progsource";
> +    repo = "maddy";
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-sVUXACT94PSPcohnOyIp7KK8baCBuf6ZNMIyk6Cfdjg=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

```suggestion
```
We aren't actually building anything here, so we can go without it

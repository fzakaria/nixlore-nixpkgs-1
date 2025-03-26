From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 13:17:54 +0000
Message-ID: <383450.rc2014125283@nixpkgs.nixlore.dev>
In-Reply-To: <383450.patch.e8eec7ac439b@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev> <383450.patch.e8eec7ac439b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#discussion_r2014125283
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    ninja
> +    pkg-config
> +  ];
> +
> +  src = fetchFromGitLab {
> +    owner = "BuildGrid";
> +    repo = "buildbox/buildbox";
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```

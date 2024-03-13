From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qdirstat: add myself as maintainer
Date: Wed, 13 Mar 2024 13:33:26 +0000
Message-ID: <295577.rc1523271007@nixpkgs.nixlore.dev>
In-Reply-To: <295577.patch.9fa8215790a5@nixpkgs.nixlore.dev>
References: <295577@nixpkgs.nixlore.dev> <295577.patch.9fa8215790a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295577#discussion_r1523271007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdirstat/package.nix b/pkgs/by-name/qd/qdirstat/package.nix
> @@ -51,7 +54,7 @@ mkDerivation {
>      description = "Graphical disk usage analyzer";
>      homepage = src.meta.homepage;

```suggestion
    homepage = "https://github.com/shundhammer/qdirstat";
```

reviewers can easily click on this

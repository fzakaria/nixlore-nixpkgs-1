From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webidl: init at 0-unstable-2025-06-15
Date: Fri, 27 Jun 2025 15:15:36 +0000
Message-ID: <419338.rc2172265480@nixpkgs.nixlore.dev>
In-Reply-To: <419338.patch.03c351dbfb48@nixpkgs.nixlore.dev>
References: <419338@nixpkgs.nixlore.dev> <419338.patch.03c351dbfb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419338#discussion_r2172265480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webidl/default.nix b/pkgs/development/python-modules/webidl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pythonImportsCheck = [
> +    "WebIDL"
> +  ];
> +
> +  # no pytests exist
> +
> +  meta = {
> +    description = "WebIDL parser written in Python";

```suggestion
    description = "WebIDL parser written in Python";
    homepage = "https://gitlab.com/verso-browser/verso";
```

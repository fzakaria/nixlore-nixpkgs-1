From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restman: init at 0.3
Date: Sun, 17 Nov 2024 15:54:56 +0000
Message-ID: <275812.rc1845496157@nixpkgs.nixlore.dev>
In-Reply-To: <275812.patch.67d1c98c12dd@nixpkgs.nixlore.dev>
References: <275812@nixpkgs.nixlore.dev> <275812.patch.67d1c98c12dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275812#discussion_r1845496157
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restman/package.nix b/pkgs/by-name/re/restman/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      package = restman;
> +      version = "restman version ${version}";
> +      command = "restman --version";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "A sleek CLI for streamlined RESTful API testing and management.";

```suggestion
    description = "CLI for streamlined RESTful API testing and management";
```

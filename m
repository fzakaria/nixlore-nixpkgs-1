From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.biothings-client: init at 0.3.1
Date: Thu, 26 Sep 2024 18:51:28 +0000
Message-ID: <344340.rc1777590763@nixpkgs.nixlore.dev>
In-Reply-To: <344340.patch.0667d782323f@nixpkgs.nixlore.dev>
References: <344340@nixpkgs.nixlore.dev> <344340.patch.0667d782323f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344340#discussion_r1777590763
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biothings-client/default.nix b/pkgs/development/python-modules/biothings-client/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    };
> +
> +    build-system = [ setuptools ];
> +    dependencies = [ requests ];
> +    pythonImportsCheck = [ "biothings_client" ];
> +
> +    meta = {
> +      changelog = "https://raw.githubusercontent.com/biothings/biothings_client.py/refs/heads/master/CHANGES.txt";

```suggestion
      changelog = "https://github.com/biothings/biothings_client.py/blob/v${version}/CHANGES.txt";
```

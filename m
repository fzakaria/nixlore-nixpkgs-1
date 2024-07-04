From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dohq-artifactory: init at 0.10.0
Date: Thu, 04 Jul 2024 04:37:57 +0000
Message-ID: <323846.rc1665103241@nixpkgs.nixlore.dev>
In-Reply-To: <323846.patch.fbc274ec8097@nixpkgs.nixlore.dev>
References: <323846@nixpkgs.nixlore.dev> <323846.patch.fbc274ec8097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323846#discussion_r1665103241
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dohq-artifactory/default.nix b/pkgs/development/python-modules/dohq-artifactory/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "dohq-artifactory";
> +  version = "0.10.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-YBjIouC9yRK3N5CfHfqI62gUWCLhrWPWutzAkxg6NlM=";
> +  };
> +
> +  disabled = pythonOlder "3.8";

```suggestion
```

We don't have that anymore

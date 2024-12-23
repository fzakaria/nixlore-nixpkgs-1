From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers: drop colemickens (plex/denon pythonPackages)
Date: Mon, 23 Dec 2024 21:37:30 +0000
Message-ID: <367727.rc1896139698@nixpkgs.nixlore.dev>
In-Reply-To: <367727.patch.452e396ce226@nixpkgs.nixlore.dev>
References: <367727@nixpkgs.nixlore.dev> <367727.patch.452e396ce226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367727#discussion_r1896139698
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/getmac/default.nix b/pkgs/development/python-modules/getmac/default.nix
> @@ -50,6 +50,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/GhostofGoes/getmac";
>      changelog = "https://github.com/GhostofGoes/getmac/blob/${version}/CHANGELOG.md";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ colemickens ];
> +    maintainers = with maintainers; [];

```suggestion
    maintainers = with maintainers; [ ];
```

to fix nixfmt

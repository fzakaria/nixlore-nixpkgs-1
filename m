From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:56:58 +0000
Message-ID: <333225.rc1736722611@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.47eadc8f5616@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.47eadc8f5616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736722611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slapd/default.nix b/pkgs/development/python-modules/slapd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "slapd" ];
> +
> +  meta = with lib; {
> +    description = "Controls a slapd process in a pythonic way";
> +    homepage = "https://github.com/python-ldap/python-slapd/tree/main";
> +    changelog = "https://github.com/python-ldap/python-slapd/blob/main/CHANGES.rst";

```suggestion
    changelog = "https://github.com/python-ldap/python-slapd/blob/${src.rev}/CHANGES.rst";
```

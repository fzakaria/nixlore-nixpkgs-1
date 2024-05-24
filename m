From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] salt-lint: add 0.9.2
Date: Fri, 24 May 2024 05:36:22 +0000
Message-ID: <313854.rc1612803603@nixpkgs.nixlore.dev>
In-Reply-To: <313854.patch.9b86424f3174@nixpkgs.nixlore.dev>
References: <313854@nixpkgs.nixlore.dev> <313854.patch.9b86424f3174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313854#discussion_r1612803603
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salt-lint/package.nix b/pkgs/by-name/sa/salt-lint/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pythonImportsCheck = [ "saltlint" ];
> +
> +  passthru.tests = {
> +    version = testers.testVersion { package = salt-lint; };
> +  };
> +
> +  meta = with lib; {
> +    description = "A command-line utility that checks for best practices in SaltStack.";

```suggestion
    description = "A command-line utility that checks for best practices in SaltStack";
```

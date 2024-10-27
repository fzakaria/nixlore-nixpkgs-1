From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinxygen: init at 1.0.4
Date: Sun, 27 Oct 2024 05:57:36 +0000
Message-ID: <351219.rc1817988612@nixpkgs.nixlore.dev>
In-Reply-To: <351219.patch.4217d1a76f21@nixpkgs.nixlore.dev>
References: <351219@nixpkgs.nixlore.dev> <351219.patch.4217d1a76f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351219#discussion_r1817988612
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sphinxygen/package.nix b/pkgs/by-name/sp/sphinxygen/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "sphinxygen";
> +  version = "1.0.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "drobilla";
> +    repo = pname;

```suggestion
    repo = "sphinxygen";
```

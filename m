From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 10 Oct 2024 10:47:18 +0000
Message-ID: <345554.rc1795188207@nixpkgs.nixlore.dev>
In-Reply-To: <345554@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795188207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/tests.nix b/pkgs/by-name/un/unblob/tests.nix
> @@ -0,0 +1,28 @@
> [...]
> +  dontBuild = true;
> +  dontInstall = true;
> +
> +  nativeCheckInputs =
> +    with python3.pkgs;
> +    [
> +      pytestCheckHook
> +      pytest-cov

```suggestion
      pytest-cov-stub
```

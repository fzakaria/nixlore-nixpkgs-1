From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Thu, 10 Oct 2024 14:15:06 +0000
Message-ID: <347640.rc1795529144@nixpkgs.nixlore.dev>
In-Reply-To: <347640.patch.226f9c8f73ba@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.patch.226f9c8f73ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1795529144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      $out/bin/git-dummy --show-completion $shell > git-dummy.$shell
> +      installShellCompletion git-dummy.$shell
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/initialcommit-com/git-dummy";
> +    description = "Generate dummy Git repositories populated with the desired number of commits, branches, and structure.";

```suggestion
    description = "Generate dummy Git repositories populated with the desired number of commits, branches, and structure";
```

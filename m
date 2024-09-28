From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splitcode: init at 0.30.0
Date: Sat, 28 Sep 2024 17:44:28 +0000
Message-ID: <345111.rc1779723547@nixpkgs.nixlore.dev>
In-Reply-To: <345111.patch.42bc59498d6a@nixpkgs.nixlore.dev>
References: <345111@nixpkgs.nixlore.dev> <345111.patch.42bc59498d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345111#discussion_r1779723547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splitcode/package.nix b/pkgs/by-name/sp/splitcode/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  checkPhase = ''
> +    mkdir func_tests
> +    cp $src/func_tests/* ./func_tests/
> +    bash ./func_tests/runtests.sh
> +  '';
> +
> +  meta = {
> +    description = "tool for flexible, efficient parsing, interpreting, and editing of technical sequences in sequencing reads.";

```suggestion
    description = "Tool for flexible, efficient parsing, interpreting, and editing of technical sequences in sequencing reads";
```

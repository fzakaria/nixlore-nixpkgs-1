From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] villain: init at 2.1.0
Date: Tue, 06 Aug 2024 05:20:29 +0000
Message-ID: <330857.rc1704923145@nixpkgs.nixlore.dev>
In-Reply-To: <330857.patch.3c282dcb850e@nixpkgs.nixlore.dev>
References: <330857@nixpkgs.nixlore.dev> <330857.patch.3c282dcb850e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330857#discussion_r1704923145
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/villain/package.nix b/pkgs/by-name/vi/villain/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    makeWrapper ${python3}/bin/python $out/bin/villain \
> +      --add-flags "$out/share/villain/Villain.py" \
> +      --prefix PYTHONPATH : ${python3Packages.makePythonPath propagatedBuildInputs}
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "High level stage 0/1 C2 framework that can handle multiple TCP socket & HoaxShell-based reverse shells, enhance their functionality with additional features and share them among connected sibling servers";

```suggestion
    description = "High level stage 0/1 C2 framework that can handle multiple TCP socket & HoaxShell-based reverse shells";
```

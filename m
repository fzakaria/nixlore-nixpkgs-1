From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eliza: init at 0-unstable-2025-02-21
Date: Tue, 04 Mar 2025 02:34:08 +0000
Message-ID: <386830.rc1978511630@nixpkgs.nixlore.dev>
In-Reply-To: <386830.patch.8cb478950261@nixpkgs.nixlore.dev>
References: <386830@nixpkgs.nixlore.dev> <386830.patch.8cb478950261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386830#discussion_r1978511630
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version=branch=master"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "A Simulation in C++ of Joseph Weizenbaum’s 1966 ELIZA";

```suggestion
    description = "C++ simulation of Joseph Weizenbaum’s 1966 ELIZA";
```

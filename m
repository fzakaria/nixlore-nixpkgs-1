From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-pexec: init at 0.4.1
Date: Sat, 24 May 2025 18:04:29 +0000
Message-ID: <409708.rc2105896401@nixpkgs.nixlore.dev>
In-Reply-To: <409708.rc2102284533@nixpkgs.nixlore.dev>
References: <409708@nixpkgs.nixlore.dev> <409708.rc2102284533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409708#discussion_r2105896401
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-pexec/package.nix b/pkgs/by-name/ku/kubectl-pexec/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Execute process with privileges in a pod";
> +    mainProgram = "kubectl-pexec";
> +    homepage = "https://github.com/ssup2/kpexec";
> +    changelog = "https://github.com/ssup2/kpexec/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.tboerger ];

This is a new rule for all packages

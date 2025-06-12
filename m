From: "netbrain" <netbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli-pac: init at 0.37.0
Date: Thu, 12 Jun 2025 15:48:38 +0000
Message-ID: <411357.rc2143108165@nixpkgs.nixlore.dev>
In-Reply-To: <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev> <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357#discussion_r2143108165
X-GitHub-Login: netbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = {
> +    homepage = "https://pipelinesascode.com";
> +    changelog = "https://github.com/openshift-pipelines/pipelines-as-code/releases/tag/v${version}";
> +    description = "CLI for interacting with Tekton Pipelines as Code";
> +    longDescription = ''

What doesn't make any difference exactly?

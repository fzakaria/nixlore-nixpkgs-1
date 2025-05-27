From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli-pac: init at 0.37.0
Date: Tue, 27 May 2025 20:53:02 +0000
Message-ID: <411357.rc2110226549@nixpkgs.nixlore.dev>
In-Reply-To: <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev> <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357#discussion_r2110226549
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    homepage = "https://pipelinesascode.com";
> +    changelog = "https://github.com/openshift-pipelines/pipelines-as-code/releases/tag/v${version}";
> +    description = "Provides a CLI for interacting with Tekton Pipelines as Code - tkn-pac";
> +    longDescription = ''
> +      tkn-pac CLI Plugin – Easily manage Pipelines-as-Code repositories.
> +    '';
> +    license = licenses.apsl20;
> +    maintainers = with maintainers; [

Can you add myself and @chmouel as maintainers as well ?

From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli-pac: init at 0.37.0
Date: Fri, 05 Sep 2025 18:19:07 +0000
Message-ID: <411357.rc2325758035@nixpkgs.nixlore.dev>
In-Reply-To: <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev> <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357#discussion_r2325758035
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +buildGoModule rec {
> +  pname = "tektoncd-cli-pac";
> +  version = "0.35.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "openshift-pipelines";
> +    repo = "pipelines-as-code";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

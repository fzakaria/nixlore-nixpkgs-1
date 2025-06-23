From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-slurm-exporter: init at 0.20
Date: Mon, 23 Jun 2025 09:48:40 +0000
Message-ID: <417482.rc2161187181@nixpkgs.nixlore.dev>
In-Reply-To: <417482.patch.1b621248486f@nixpkgs.nixlore.dev>
References: <417482@nixpkgs.nixlore.dev> <417482.patch.1b621248486f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417482#discussion_r2161187181
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix b/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "prometheus-slurm-exporter";
> +  version = "0.20";
> +
> +  src = fetchFromGitHub {
> +    owner = "vpenso";
> +    repo = "prometheus-slurm-exporter";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```

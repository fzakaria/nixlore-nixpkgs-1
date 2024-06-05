From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubefetch: init at 0.7.2
Date: Wed, 05 Jun 2024 09:32:01 +0000
Message-ID: <312735.rc1627362485@nixpkgs.nixlore.dev>
In-Reply-To: <312735.patch.5eb5d610c429@nixpkgs.nixlore.dev>
References: <312735@nixpkgs.nixlore.dev> <312735.patch.5eb5d610c429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312735#discussion_r1627362485
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubefetch/package.nix b/pkgs/by-name/ku/kubefetch/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-ksnqlfm++Np5I7ZUXvVPgm3T2hHM6x9sAWdmK0Whn5k=";
> +  };
> +
> +  vendorHash = "sha256-qsncOsCxepySJI+rJnzbIGxSWlxMzqShtzcEoJD2UPw=";
> +
> +  meta = {
> +    description = "Neofetch for Kubernetes Clusters";
> +    longDescription = "A neofetch-like tool to show info about your Kubernetes Cluster.";

```suggestion
    description = "A neofetch-like tool to show info about your Kubernetes Cluster";
```

The `longDescription` can be `description`, and original `description` can be removed.

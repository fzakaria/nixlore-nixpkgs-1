From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdlfmt: init at 0.0.3
Date: Sun, 27 Oct 2024 00:38:26 +0000
Message-ID: <351460.rc1817956419@nixpkgs.nixlore.dev>
In-Reply-To: <351460.patch.3d916bdece85@nixpkgs.nixlore.dev>
References: <351460@nixpkgs.nixlore.dev> <351460.patch.3d916bdece85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351460#discussion_r1817956419
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdlfmt/package.nix b/pkgs/by-name/kd/kdlfmt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-7HSDz/JI5VuTdM/Hv+nq+ddpQg31Q1v7Ct5gz2PfdmE=";
> +
> +  meta = {
> +    description = "A formatter for kdl documents";
> +    homepage = "https://github.com/hougesen/kdlfmt.git";
> +    changelog = "https://github.com/hougesen/kdlfmt/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/hougesen/kdlfmt/blob/v${version}/CHANGELOG.md";
```

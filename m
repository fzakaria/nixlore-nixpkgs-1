From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hcp: init at 0.8.0
Date: Thu, 02 Jan 2025 10:20:58 +0000
Message-ID: <370162.rc1900728049@nixpkgs.nixlore.dev>
In-Reply-To: <370162.patch.845e0e72b22e@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev> <370162.patch.845e0e72b22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162#discussion_r1900728049
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    homepage = "https://github.com/hashicorp/hcp";
> +    changelog = "https://github.com/hashicorp/hcp/raw/v${version}/CHANGELOG.md";
> +    mainProgram = "hcp";
> +    license = [ licenses.mpl20 ];
> +    maintainers = with maintainers; [
> +      dbreyfogle
> +    ];
> +  };

```suggestion
  meta = {
    description = "HCP Command-Line Interface";
    homepage = "https://github.com/hashicorp/hcp";
    changelog = "https://github.com/hashicorp/hcp/raw/v${version}/CHANGELOG.md";
    mainProgram = "hcp";
    license = [ lib.licenses.mpl20 ];
    maintainers = with lib.maintainers; [
      dbreyfogle
    ];
  };
```
See #208242

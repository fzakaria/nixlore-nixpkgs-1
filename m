From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hcp: init at 0.8.0
Date: Tue, 07 Jan 2025 05:26:18 +0000
Message-ID: <370162.rc1904922278@nixpkgs.nixlore.dev>
In-Reply-To: <370162.patch.845e0e72b22e@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev> <370162.patch.845e0e72b22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162#discussion_r1904922278
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    homepage = "https://github.com/hashicorp/hcp";
> +    changelog = "https://github.com/hashicorp/hcp/raw/v${version}/CHANGELOG.md";
> +    mainProgram = "hcp";
> +    license = [ lib.licenses.mpl20 ];
> +    maintainers = with lib.maintainers; [
> +      dbreyfogle
> +    ];
> +  };

`meta = with lib; {`

Change license to single license and not a list.

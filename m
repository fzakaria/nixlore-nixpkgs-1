From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-ui: init at 1.0.4
Date: Fri, 11 Apr 2025 12:01:10 +0000
Message-ID: <397879.rc2039410819@nixpkgs.nixlore.dev>
In-Reply-To: <397879.patch.ab0699e79f08@nixpkgs.nixlore.dev>
References: <397879@nixpkgs.nixlore.dev> <397879.patch.ab0699e79f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397879#discussion_r2039410819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    homepage = "https://github.com/rclone-ui/rclone-ui";
> +    changelog = "https://github.com/rclone-ui/rclone-ui/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "rclone-ui";
> +  };
> +
> +})

```suggestion
  };
})
```
big nit

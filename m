From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsx: init at 4.19.3
Date: Thu, 20 Mar 2025 16:36:36 +0000
Message-ID: <391467.rc2006043357@nixpkgs.nixlore.dev>
In-Reply-To: <391467.r2703420405@nixpkgs.nixlore.dev>
References: <391467@nixpkgs.nixlore.dev> <391467.r2703420405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391467#discussion_r2006043357
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsx/remove-docs.patch b/pkgs/by-name/ts/tsx/remove-docs.patch
> @@ -0,0 +1,8 @@
> +diff --git a/pnpm-workspace.yaml b/pnpm-workspace.yaml
> +deleted file mode 100644
> +index 28756fa..0000000
> +--- a/pnpm-workspace.yaml
> ++++ /dev/null
> +@@ -1,2 +0,0 @@
> +-packages:
> +-  - docs

could probably just remove with `substituteInPlace`

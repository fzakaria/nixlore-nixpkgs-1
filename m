From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2025.5.1 -> 2025.6.0
Date: Sat, 28 Jun 2025 18:19:57 +0000
Message-ID: <420516.rc2173480143@nixpkgs.nixlore.dev>
In-Reply-To: <420516.patch.7dab3f1b3662@nixpkgs.nixlore.dev>
References: <420516@nixpkgs.nixlore.dev> <420516.patch.7dab3f1b3662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420516#discussion_r2173480143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/fix-lock-files.diff b/pkgs/by-name/bi/bitwarden-desktop/fix-lock-files.diff
> @@ -0,0 +1,282 @@
> [...]
> +index 05663ea7e0..eadd75e598 100644
> +--- a/apps/desktop/desktop_native/Cargo.lock
> ++++ b/apps/desktop/desktop_native/Cargo.lock
> +@@ -162,7 +162,7 @@ dependencies = [
> +  "serde_repr",
> +  "tokio",
> +  "url",
> +- "zbus 5.6.0",

In https://github.com/bitwarden/clients/commit/fc9ce266ba60e489ad78eb919f7b439192af4ff1 basically the same change happened

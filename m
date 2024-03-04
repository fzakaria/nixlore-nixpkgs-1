From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Mon, 04 Mar 2024 21:42:50 +0000
Message-ID: <289664.rc1511836091@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1511836091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +, libayatana-appindicator
> +, git
> +}:
> +
> +let
> +  version = "0.10.11";
> +in
> +assert lib.assertMsg (version == gitbutler-ui.version) "The GitButler version does not match the GitButler UI version!";

```suggestion
```
if we inherit the version anyway, then there is not really a point doing this

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Tue, 28 May 2024 10:24:49 +0000
Message-ID: <289664.rc1616979302@nixpkgs.nixlore.dev>
In-Reply-To: <289664.rc1511836091@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.rc1511836091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1616979302
X-GitHub-Login: jtojnar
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

I think it might be useful to prevent improper overrides. But the current version will not do that, as you point out.

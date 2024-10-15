From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsdiag: init at 2.5.0
Date: Tue, 15 Oct 2024 11:43:45 +0000
Message-ID: <348593.rc1801008680@nixpkgs.nixlore.dev>
In-Reply-To: <348593@nixpkgs.nixlore.dev>
References: <348593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348593#discussion_r1801008680
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attack-flow/package.nix b/pkgs/by-name/at/attack-flow/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "attack-flow";
> +  version = "2.1.7";

```suggestion
  version = "2.2.7";
```
Is this intentional?

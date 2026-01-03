From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sat, 03 Jan 2026 03:15:27 +0000
Message-ID: <399463.rc2658679476@nixpkgs.nixlore.dev>
In-Reply-To: <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2658679476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +  # fetch packaged agent, this allows us access to agent + systemd unit files in one archive
> +  # refer to https://checkmk.com/download?platform=cmk&distribution=redhat&release=el9&edition=cre
> +  src = fetchurl {
> +    url = "https://download.checkmk.com/checkmk/${major}/check-mk-raw-${major}-el9-38.x86_64.rpm";
> +    hash = "sha256-/E3ueempOW2P2GaSBR/N8iMnBLY/q8obR/V/oY45baQ=";
> +  };
> +
> +  # we need dpkg for unpacking the debian version

```suggestion
```

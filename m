From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Tue, 06 Aug 2024 06:28:27 +0000
Message-ID: <332501.rc1704977810@nixpkgs.nixlore.dev>
In-Reply-To: <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1704977810
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
> @@ -0,0 +1,51 @@
> [...]
> +  local url="$3"
> +  local hash="$4"
> +  cat >> "$VERSIONS_FILE" << EOF
> +
> +[${architecture}-${operating_system}]
> +url="$url"
> +hash="$hash"
> +EOF

It seems easy enough to generate valid nix code here to avoid the need to convert from toml to nix. What are the advantages of using toml here?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpls: 0.1.14 -> 0.1.15
Date: Fri, 25 Oct 2024 22:35:47 +0000
Message-ID: <349717.rc1817425975@nixpkgs.nixlore.dev>
In-Reply-To: <349717.patch.0b7768a68c75@nixpkgs.nixlore.dev>
References: <349717@nixpkgs.nixlore.dev> <349717.patch.0b7768a68c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349717#discussion_r1817425975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls-bin/update.py b/pkgs/by-name/st/starpls-bin/update.py
> @@ -0,0 +1,50 @@
> [...]
> +    "aarch64-linux": "linux-aarch64",
> +    "aarch64-darwin": "darwin-arm64",
> +}
> +
> +if __name__ == "__main__":
> +    resp = httpx.get(
> +        "https://api.github.com/repos/withered-magic/starpls/releases/latest"
> +    )

This should optionally take a GITHUB_TOKEN

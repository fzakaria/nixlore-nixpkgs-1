From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmj2: init at 2.5.2-unstable-2023-06-27
Date: Mon, 02 Dec 2024 18:16:29 +0000
Message-ID: <265991.rc1866363426@nixpkgs.nixlore.dev>
In-Reply-To: <265991.patch.e7c21191edfd@nixpkgs.nixlore.dev>
References: <265991@nixpkgs.nixlore.dev> <265991.patch.e7c21191edfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265991#discussion_r1866363426
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmj2/package.nix b/pkgs/by-name/mm/mmj2/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "digama0";
> +    repo = "mmj2";
> +    fetchSubmodules = true;
> +    rev = "1cd95c1fe4435899c8575644fccb412dd77d79e4";
> +    hash = "sha256-WYBrLY04+bJGzjRMs8LgHnI6lMRhQKyz15DIoLeiE2s=";
> +  };
> +
> +  mvnHash = "sha256-CschlZQWuIdnn3Rk+WSWsfiMAxzWSP6SL3ggNw1Rp+M=";

```suggestion
  mvnHash = "sha256-fu/q6CTvSllrfgnKNX6aIuPO65H/q0IPCHFuWmOFOvM=";
```

From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Sun, 08 Jun 2025 17:43:38 +0000
Message-ID: <414760.rc2134783363@nixpkgs.nixlore.dev>
In-Reply-To: <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev> <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#discussion_r2134783363
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-nh7prQzqPbRQUYzJUZ4cAILdn2ElRdEkiRXyJdrtf9A=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    qt6.qtbase.dev

```suggestion
```

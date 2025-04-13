From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ism7mqtt: init at 0.0.17
Date: Sun, 13 Apr 2025 17:47:45 +0000
Message-ID: <398331.rc2041174582@nixpkgs.nixlore.dev>
In-Reply-To: <398331.patch.4d2c9f9992c7@nixpkgs.nixlore.dev>
References: <398331@nixpkgs.nixlore.dev> <398331.patch.4d2c9f9992c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398331#discussion_r2041174582
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/ism7mqtt/package.nix b/pkgs/by-name/is/ism7mqtt/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.0.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "zivillian";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-hswtuIJqpPCnRNHQ0Uq2NtKY06dERSmc4+nB8BKUjao=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "zivillian";
    repo = "ism7mqtt";
    tag = "v${version}";
    hash = "sha256-hswtuIJqpPCnRNHQ0Uq2NtKY06dERSmc4+nB8BKUjao=";
  };
```

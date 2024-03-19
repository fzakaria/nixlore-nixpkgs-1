From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Tue, 19 Mar 2024 07:18:55 +0000
Message-ID: <291245.rc1529847737@nixpkgs.nixlore.dev>
In-Reply-To: <291245.patch.b4015067b28b@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.patch.b4015067b28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1529847737
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opshin/package.nix b/pkgs/by-name/op/opshin/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "OpShin";
> +    repo = "opshin";
> +    rev = version;
> +    hash = "sha256-fJlPeVAuEf80FVxdXnaKASLmjMEgz6ysXenUY72+sos=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    setuptools

Non-blocking nit: I generally prefer lists like this to be alphabetically ordered to make updating/reasoning about them a bit easier later on 😄

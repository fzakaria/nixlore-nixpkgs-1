From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 9.6 -> 10.3
Date: Thu, 05 Dec 2024 23:20:18 +0000
Message-ID: <356025.rc1872298664@nixpkgs.nixlore.dev>
In-Reply-To: <356025.r2483211729@nixpkgs.nixlore.dev>
References: <356025@nixpkgs.nixlore.dev> <356025.r2483211729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356025#discussion_r1872298664
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zxcvbn-rs-py/default.nix b/pkgs/development/python-modules/zxcvbn-rs-py/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python bindings for zxcvbn-rs, the Rust implementation of zxcvbn";
> +    homepage = "https://github.com/fief-dev/zxcvbn-rs-py";
> +    changelog = "https://github.com/fief-dev/zxcvbn-rs-py/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hulr ];
> +  };

```suggestion
  meta = {
    description = "Python bindings for zxcvbn-rs, the Rust implementation of zxcvbn";
    homepage = "https://github.com/fief-dev/zxcvbn-rs-py";
    changelog = "https://github.com/fief-dev/zxcvbn-rs-py/releases/tag/${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ hulr ];
  };
```

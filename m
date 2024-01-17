From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorem: init at 1.3
Date: Wed, 17 Jan 2024 18:47:14 +0000
Message-ID: <281569.rc1456302607@nixpkgs.nixlore.dev>
In-Reply-To: <281569.patch.6054c3901de9@nixpkgs.nixlore.dev>
References: <281569@nixpkgs.nixlore.dev> <281569.patch.6054c3901de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281569#discussion_r1456302607
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lorem/package.nix b/pkgs/by-name/lo/lorem/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Generate placeholder text";
> +    homepage = "https://gitlab.gnome.org/World/design/lorem";
> +    changelog = "https://gitlab.gnome.org/World/design/lorem/-/releases/${version}";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ michaelgrahamevans ];
> +  };

```suggestion
    mainProgram = "lorem";
  };
```

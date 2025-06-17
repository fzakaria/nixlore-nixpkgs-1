From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Tue, 17 Jun 2025 05:44:20 +0000
Message-ID: <416030.rc2151368972@nixpkgs.nixlore.dev>
In-Reply-To: <416030.patch.d1cbf3d36fd3@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev> <416030.patch.d1cbf3d36fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#discussion_r2151368972
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-pinyin-completion-rs/package.nix b/pkgs/by-name/ba/bash-pinyin-completion-rs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  cargoHash = "sha256-SAegFsmn91xrWg0o7lHgk+vRqTQhabev9dP+Lbk/h5s=";
> +
> +  postInstall = ''
> +    substituteInPlace scripts/bash_pinyin_completion \
> +      --replace-fail 'bash-pinyin-completion-rs' '$out/bin/bash-pinyin-completion-rs' \

```suggestion
      --replace-fail 'bash-pinyin-completion-rs' "$out/bin/bash-pinyin-completion-rs" \
```

I corrected this in my suggestion shortly afterwards

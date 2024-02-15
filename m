From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos-lsp: init at 0.1.12
Date: Thu, 15 Feb 2024 12:51:34 +0000
Message-ID: <289022.rc1490963363@nixpkgs.nixlore.dev>
In-Reply-To: <289022.patch.cba91a90cc09@nixpkgs.nixlore.dev>
References: <289022@nixpkgs.nixlore.dev> <289022.patch.cba91a90cc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289022#discussion_r1490963363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typos-lsp/package.nix b/pkgs/by-name/ty/typos-lsp/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Source code spell checker";
> +    homepage = "https://github.com/tekumara/typos-lsp";
> +    changelog = "https://github.com/tekumara/typos-lsp/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [tarantoj];
> +  };

```suggestion
    license = licenses.mit;
    maintainers = with maintainers; [tarantoj];
    mainProgram = "typos-lsp";
  };
```
